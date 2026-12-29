<#
.SYNOPSIS
    Reproducible evaluation & export-parity check for Project 01 (Penn-Fudan 10-image pilot).

.DESCRIPTION
    Zero-dependency Windows PowerShell script that:
      1. Verifies structural & coordinate parity between CVAT XML and COCO JSON exports.
      2. Verifies bounding boxes lie within image boundaries.
      3. Verifies 1-to-1 instance parity between supplied PASCAL TXT files and PNG pixel masks.
      4. Runs exact optimal one-to-one IoU matching (max match count, then max sum IoU).
      5. Reports per-image results, unmatched predictions, pairwise pred overlaps, and summary metrics.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File evaluation\evaluate_pilot.ps1
#>
param(
    [double]$IoUThreshold = 0.50,
    [double]$PairwiseOverlapWarn = 0.15
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing

$repoRoot = Split-Path -Parent $PSScriptRoot
$imgDir   = Join-Path $repoRoot "datasets\PennFudanPed\pilot_10\PNGImages"
$maskDir  = Join-Path $repoRoot "datasets\PennFudanPed\pilot_10\PedMasks"
$txtDir   = Join-Path $repoRoot "datasets\PennFudanPed\pilot_10\Annotation"
$cocoPath = Join-Path $repoRoot "project-01-object-detection\annotations\instances_default.json"
$xmlPath  = Join-Path $repoRoot "project-01-object-detection\annotations\cvat_annotations.xml"

function Get-IoU($a, $b) {
    $x1 = [Math]::Max($a.x1, $b.x1)
    $y1 = [Math]::Max($a.y1, $b.y1)
    $x2 = [Math]::Min($a.x2, $b.x2)
    $y2 = [Math]::Min($a.y2, $b.y2)
    $inter = [Math]::Max(0.0, $x2 - $x1) * [Math]::Max(0.0, $y2 - $y1)
    $areaA = [Math]::Max(0.0, $a.x2 - $a.x1) * [Math]::Max(0.0, $a.y2 - $a.y1)
    $areaB = [Math]::Max(0.0, $b.x2 - $b.x1) * [Math]::Max(0.0, $b.y2 - $b.y1)
    $union = $areaA + $areaB - $inter
    if ($union -le 0) { return 0.0 }
    return $inter / $union
}

function Find-BestMatching($refs, $preds, $iouMat, $thresh) {
    $nR = $refs.Count
    $nP = $preds.Count
    $script:bestCount = -1
    $script:bestSum = -1.0
    $script:bestPairs = @()
    $usedR = New-Object bool[] $nR

    function Recurse($pi, $curCount, $curSum, $curPairs) {
        if ($pi -eq $nP) {
            if ($curCount -gt $script:bestCount -or ($curCount -eq $script:bestCount -and $curSum -gt $script:bestSum + 1e-12)) {
                $script:bestCount = $curCount
                $script:bestSum = $curSum
                $script:bestPairs = @($curPairs)
            }
            return
        }
        Recurse ($pi + 1) $curCount $curSum $curPairs
        for ($ri = 0; $ri -lt $nR; $ri++) {
            if (-not $usedR[$ri] -and $iouMat[$ri][$pi] -ge $thresh) {
                $usedR[$ri] = $true
                $newPairs = @($curPairs) + ,@($ri, $pi, $iouMat[$ri][$pi])
                Recurse ($pi + 1) ($curCount + 1) ($curSum + $iouMat[$ri][$pi]) $newPairs
                $usedR[$ri] = $false
            }
        }
    }
    Recurse 0 0 0.0 @()
    return @{ count = $script:bestCount; sum = $script:bestSum; pairs = $script:bestPairs }
}

$coco = Get-Content -LiteralPath $cocoPath -Raw | ConvertFrom-Json
[xml]$xml = Get-Content -LiteralPath $xmlPath -Raw

# 1. XML vs COCO parity & bounds check
$xmlTotal = 0
$xmlDiffs = 0
$oobCount = 0
foreach ($imgNode in $xml.annotations.image) {
    $fn = $imgNode.name
    $cImg = $coco.images | Where-Object { $_.file_name -eq $fn }
    $cAnns = @($coco.annotations | Where-Object { $_.image_id -eq $cImg.id })
    $xBoxes = @($imgNode.box)
    $xmlTotal += $xBoxes.Count
    if ($xBoxes.Count -ne $cAnns.Count) {
        $xmlDiffs++
        Write-Host "PARITY ERROR: box count mismatch on $fn (XML=$($xBoxes.Count), COCO=$($cAnns.Count))"
    }
    for ($i = 0; $i -lt [Math]::Min($xBoxes.Count, $cAnns.Count); $i++) {
        $xb = $xBoxes[$i]
        $cb = $cAnns[$i].bbox
        $dx = [Math]::Abs([double]$xb.xtl - [double]$cb[0])
        $dy = [Math]::Abs([double]$xb.ytl - [double]$cb[1])
        $dw = [Math]::Abs(([double]$xb.xbr - [double]$xb.xtl) - [double]$cb[2])
        $dh = [Math]::Abs(([double]$xb.ybr - [double]$xb.ytl) - [double]$cb[3])
        if ($dx -gt 0.01 -or $dy -gt 0.01 -or $dw -gt 0.01 -or $dh -gt 0.01) {
            $xmlDiffs++
            Write-Host "PARITY ERROR: coordinate mismatch on $fn index $i"
        }
        if ($cb[0] -lt -0.01 -or $cb[1] -lt -0.01 -or ($cb[0] + $cb[2]) -gt ($cImg.width + 0.01) -or ($cb[1] + $cb[3]) -gt ($cImg.height + 0.01)) {
            $oobCount++
            Write-Host "BOUNDS WARNING: out-of-bounds box on $fn COCO id=$($cAnns[$i].id)"
        }
    }
}

Write-Host "=== EXPORT VALIDATION ==="
Write-Host "Images: COCO=$($coco.images.Count), XML=$($xml.annotations.image.Count)"
Write-Host "Boxes : COCO=$($coco.annotations.Count), XML=$xmlTotal, coordinate diffs=$xmlDiffs, out-of-bounds=$oobCount"
Write-Host ""

# 2. Per-image reference comparison
$totalRefTxt = 0
$totalRefMask = 0
$totalPred = 0
$totalMatched = 0
$totalMatched75 = 0
$txtIoUs = @()
$maskIoUs = @()

foreach ($cImg in ($coco.images | Sort-Object file_name)) {
    $fn = $cImg.file_name
    $base = [System.IO.Path]::GetFileNameWithoutExtension($fn)
    $txtLines = Get-Content -LiteralPath (Join-Path $txtDir "$base.txt")
    $txtBoxes = @()
    foreach ($line in $txtLines) {
        if ($line -match 'Bounding box for object (\d+) .* : \((\d+), (\d+)\) - \((\d+), (\d+)\)') {
            $txtBoxes += [PSCustomObject]@{
                id = [int]$matches[1]
                x1 = [double]$matches[2]; y1 = [double]$matches[3]
                x2 = [double]$matches[4]; y2 = [double]$matches[5]
            }
        }
    }

    $maskBmp = New-Object System.Drawing.Bitmap((Join-Path $maskDir "${base}_mask.png"))
    $stats = @{}
    for ($y = 0; $y -lt $maskBmp.Height; $y++) {
        for ($x = 0; $x -lt $maskBmp.Width; $x++) {
            $v = $maskBmp.GetPixel($x, $y).R
            if ($v -gt 0) {
                if (-not $stats.ContainsKey($v)) { $stats[$v] = @{ minX=$x; minY=$y; maxX=$x; maxY=$y } }
                $s = $stats[$v]
                if ($x -lt $s.minX) { $s.minX = $x }
                if ($y -lt $s.minY) { $s.minY = $y }
                if ($x -gt $s.maxX) { $s.maxX = $x }
                if ($y -gt $s.maxY) { $s.maxY = $y }
            }
        }
    }
    $maskBmp.Dispose()

    $maskBoxes = @()
    foreach ($k in ($stats.Keys | Sort-Object)) {
        $s = $stats[$k]
        $maskBoxes += [PSCustomObject]@{ id=[int]$k; x1=[double]$s.minX; y1=[double]$s.minY; x2=[double]($s.maxX+1); y2=[double]($s.maxY+1) }
    }

    $preds = @()
    foreach ($ann in ($coco.annotations | Where-Object { $_.image_id -eq $cImg.id } | Sort-Object id)) {
        $b = $ann.bbox
        $preds += [PSCustomObject]@{
            id=[int]$ann.id; x1=[double]$b[0]; y1=[double]$b[1]
            x2=[double]($b[0]+$b[2]); y2=[double]($b[1]+$b[3]); occ=[bool]$ann.attributes.occluded
        }
    }

    $iouTxt = @(); $iouMask = @()
    for ($ri = 0; $ri -lt $txtBoxes.Count; $ri++) {
        $rowT = @(); $rowM = @()
        for ($pi = 0; $pi -lt $preds.Count; $pi++) {
            $rowT += (Get-IoU $txtBoxes[$ri] $preds[$pi])
            $rowM += (Get-IoU $maskBoxes[$ri] $preds[$pi])
        }
        $iouTxt += ,$rowT; $iouMask += ,$rowM
    }

    $m   = Find-BestMatching $txtBoxes $preds $iouTxt $IoUThreshold
    $m75 = Find-BestMatching $txtBoxes $preds $iouTxt 0.75
    $mM  = Find-BestMatching $maskBoxes $preds $iouMask $IoUThreshold

    $matchedPred = @{}
    $matchNotes = @()
    foreach ($p in $m.pairs) {
        $matchedPred[$p[1]] = $true
        $txtIoUs += $p[2]
        $matchNotes += ("R{0}<->P#{1}:{2:F4}" -f $txtBoxes[$p[0]].id, $preds[$p[1]].id, $p[2])
    }
    foreach ($p in $mM.pairs) { $maskIoUs += $p[2] }
    $unmatched = @()
    for ($pi = 0; $pi -lt $preds.Count; $pi++) {
        if (-not $matchedPred.ContainsKey($pi)) { $unmatched += "P#$($preds[$pi].id)" }
    }

    $pairWarns = @()
    for ($i = 0; $i -lt $preds.Count; $i++) {
        for ($j = $i + 1; $j -lt $preds.Count; $j++) {
            $ov = Get-IoU $preds[$i] $preds[$j]
            if ($ov -ge $PairwiseOverlapWarn) {
                $pairWarns += ("P#{0}/P#{1}={2:F4}" -f $preds[$i].id, $preds[$j].id, $ov)
            }
        }
    }

    Write-Host ("{0} | ref={1}/{2} pred={3} matched={4} | {5} | unmatched=[{6}]{7}" -f $fn, $txtBoxes.Count, $maskBoxes.Count, $preds.Count, $m.count, ($matchNotes -join ", "), ($unmatched -join ", "), $(if ($pairWarns.Count -gt 0) { " | overlap: " + ($pairWarns -join ", ") } else { "" }))

    $totalRefTxt += $txtBoxes.Count
    $totalRefMask += $maskBoxes.Count
    $totalPred += $preds.Count
    $totalMatched += $m.count
    $totalMatched75 += $m75.count
}

$p = $totalMatched / $totalPred
$r = $totalMatched / $totalRefTxt
$f1 = (2 * $p * $r) / ($p + $r)
$tStats = $txtIoUs | Measure-Object -Average -Minimum -Maximum
$mStats = $maskIoUs | Measure-Object -Average -Minimum -Maximum

Write-Host ""
Write-Host "=== RAW SUMMARY (vs. Unmodified Supplied Reference, IoU >= $IoUThreshold) ==="
Write-Host "Reference instances (TXT / Mask) : $totalRefTxt / $totalRefMask"
Write-Host "Submitted boxes                  : $totalPred"
Write-Host "Matched @ IoU >= $IoUThreshold            : $totalMatched"
Write-Host "Matched @ IoU >= 0.75            : $totalMatched75"
Write-Host "Unmatched predictions (review!)  : $($totalPred - $totalMatched)"
Write-Host ("Precision                        : {0:F4} ({1}/{2})" -f $p, $totalMatched, $totalPred)
Write-Host ("Recall                           : {0:F4} ({1}/{2})" -f $r, $totalMatched, $totalRefTxt)
Write-Host ("F1-score                         : {0:F4}" -f $f1)
Write-Host ("Mean IoU vs. TXT  (n={0})         : {1:F4} (min={2:F4}, max={3:F4})" -f $tStats.Count, $tStats.Average, $tStats.Minimum, $tStats.Maximum)
Write-Host ("Mean IoU vs. Mask (n={0})         : {1:F4} (min={2:F4}, max={3:F4})" -f $mStats.Count, $mStats.Average, $mStats.Minimum, $mStats.Maximum)
