Add-Type -AssemblyName System.Drawing

$width = 1600
$height = 1050
$bitmap = New-Object System.Drawing.Bitmap($width, $height)
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.Clear([System.Drawing.Color]::White)

$navy = [System.Drawing.Color]::FromArgb(20, 42, 68)
$blue = [System.Drawing.Color]::FromArgb(36, 150, 243)
$teal = [System.Drawing.Color]::FromArgb(0, 121, 107)
$lightBlue = [System.Drawing.Color]::FromArgb(232, 244, 253)
$lightTeal = [System.Drawing.Color]::FromArgb(232, 247, 244)
$gray = [System.Drawing.Color]::FromArgb(85, 98, 112)
$blackPen = New-Object System.Drawing.Pen($gray, 3)
$arrowPen = New-Object System.Drawing.Pen($gray, 4)
$fontTitle = New-Object System.Drawing.Font('Arial', 30, [System.Drawing.FontStyle]::Bold)
$fontSection = New-Object System.Drawing.Font('Arial', 22, [System.Drawing.FontStyle]::Bold)
$font = New-Object System.Drawing.Font('Arial', 19)
$fontSmall = New-Object System.Drawing.Font('Arial', 16)
$brushDark = New-Object System.Drawing.SolidBrush($navy)
$brushGray = New-Object System.Drawing.SolidBrush($gray)

function Text($value, $x, $y, $fontValue = $font, $brushValue = $brushDark) {
    $graphics.DrawString($value, $fontValue, $brushValue, $x, $y)
}
function Box($x, $y, $w, $h, $label, $fill, $fontValue = $fontSection) {
    $graphics.FillRectangle([System.Drawing.Brushes]::White, $x, $y, $w, $h)
    $graphics.FillRectangle((New-Object System.Drawing.SolidBrush -ArgumentList $fill), $x, $y, $w, $h)
    $graphics.DrawRectangle($blackPen, $x, $y, $w, $h)
    $size = $graphics.MeasureString($label, $fontValue)
    Text $label ($x + ($w - $size.Width) / 2) ($y + ($h - $size.Height) / 2) $fontValue
}
function Arrow($x1, $y1, $x2, $y2) {
    $graphics.DrawLine($arrowPen, $x1, $y1, $x2, $y2)
    $points = [System.Drawing.Point[]]@(
        [System.Drawing.Point]::new([int]$x2, [int]$y2),
        [System.Drawing.Point]::new([int]($x2 - 14), [int]($y2 - 10)),
        [System.Drawing.Point]::new([int]($x2 - 14), [int]($y2 + 10)))
    $graphics.FillPolygon((New-Object System.Drawing.SolidBrush -ArgumentList $gray), $points)
}

Text 'Docker Architecture' 585 30 $fontTitle
Text 'Images flow from a registry; the engine turns them into isolated containers.' 350 75 $fontSmall $brushGray

Box 560 125 480 70 'Docker Hub / Registry' $lightBlue
Arrow 800 195 800 250
Text 'pull / push' 825 215 $fontSmall $brushGray

$hostRect = New-Object System.Drawing.Rectangle(100, 245, 1400, 650)
$graphics.FillRectangle((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(248, 250, 252))), $hostRect)
$graphics.DrawRectangle((New-Object System.Drawing.Pen($navy, 5)), $hostRect)
Text 'Docker Host' 135 265 $fontTitle

Box 155 350 280 90 'Docker CLI' $lightBlue
Text 'Local API client' 210 405 $fontSmall $brushGray
Arrow 435 395 550 395
Text '/var/run/docker.sock' 455 345 $fontSmall $brushGray

Box 550 315 500 235 'Docker Engine' $lightTeal
Text 'Images | Networks | Volumes' 635 370 $font $brushGray
Box 650 410 300 55 'containerd' ([System.Drawing.Color]::White) $fontSection
Arrow 800 465 800 490
Box 700 490 200 45 'runc' ([System.Drawing.Color]::White) $fontSection

Text 'container runtime boundary' 660 565 $fontSmall $brushGray
Arrow 800 550 800 625
Text 'create / start / stop' 825 575 $fontSmall $brushGray

Box 180 680 300 100 'Container 1' $lightBlue
Box 650 680 300 100 'Container 2' $lightBlue
Box 1120 680 300 100 'Container 3' $lightBlue
Text 'isolated process + filesystem + network' 250 735 $fontSmall $brushGray
Text 'isolated process + filesystem + network' 720 735 $fontSmall $brushGray
Text 'isolated process + filesystem + network' 1190 735 $fontSmall $brushGray

Arrow 800 625 330 680
Arrow 800 625 800 680
Arrow 800 625 1270 680

Box 170 945 370 65 'Remote Docker Client' $lightBlue
Arrow 540 978 1080 978
Text 'TCP port 2375 (insecure; protect or use TLS)' 620 925 $fontSmall $brushGray
Box 1080 945 340 65 'Docker Engine API' $lightTeal $font

$path = Join-Path $PSScriptRoot 'docker-architecture.png'
$bitmap.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bitmap.Dispose()
