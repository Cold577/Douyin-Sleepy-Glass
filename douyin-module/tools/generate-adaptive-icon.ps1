# Preserve the original note, extending its pale diagonal background into the
# adaptive icon's masked overflow. Android displays the center 72 of 108dp;
# the note stays inside the central 66dp safe circle. No nested icon tile.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$res = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../src/main/res'))
$source = [System.Drawing.Bitmap]::new((Join-Path $res 'drawable-nodpi/ic_sleepyliquid_355.png'))
$foreground = [System.Drawing.Bitmap]::new(648, 648, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$graphics = $null
try {
    for ($y = 0; $y -lt 648; $y++) {
        for ($x = 0; $x -lt 648; $x++) {
            $t = (($x - 108) + ($y - 108)) / 432.0
            $r = [int][Math]::Clamp([Math]::Round(255 - 7 * $t), 0, 255)
            $g = [int][Math]::Clamp([Math]::Round(255 - 11 * $t), 0, 255)
            $b = [int][Math]::Clamp([Math]::Round(255 - 3 * $t), 0, 255)
            $foreground.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(255, $r, $g, $b))
        }
    }
    $graphics = [System.Drawing.Graphics]::FromImage($foreground)
    $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $graphics.DrawImage($source, [System.Drawing.Rectangle]::new(108, 108, 432, 432))
    $foreground.Save((Join-Path $res 'drawable-nodpi/ic_sleepyliquid_foreground.png'),
        [System.Drawing.Imaging.ImageFormat]::Png)
} finally {
    if ($null -ne $graphics) { $graphics.Dispose() }
    $foreground.Dispose()
    $source.Dispose()
}
