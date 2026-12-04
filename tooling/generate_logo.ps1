Add-Type -AssemblyName System.Drawing

$root = 'D:\number_bomb_flutter'
$source = Join-Path $root 'assets\branding\yici_number_bomb_logo.png'
$icon = Join-Path $root 'assets\branding\yici_number_bomb_icon.png'

function New-LogoBitmap([int]$size, [bool]$withWordmark) {
  $bitmap = New-Object System.Drawing.Bitmap($size, $size)
  $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
  $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $graphics.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
  $bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush([System.Drawing.Rectangle]::new(0, 0, $size, $size), [System.Drawing.Color]::FromArgb(16, 10, 13), [System.Drawing.Color]::FromArgb(42, 15, 22), 45)
  $graphics.FillRectangle($bg, 0, 0, $size, $size)
  $gridPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(18, 255, 90, 69), [int]($size*.003)); $graphics.DrawLine($gridPen, 0, [int]($size*.25), $size, [int]($size*.25)); $graphics.DrawLine($gridPen, 0, [int]($size*.75), $size, [int]($size*.75)); $graphics.DrawLine($gridPen, [int]($size*.25), 0, [int]($size*.25), $size); $graphics.DrawLine($gridPen, [int]($size*.75), 0, [int]($size*.75), $size)
  $center = [int]($size * .5); $bombR = [int]($size * .232)
  $ringPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(160, 255, 90, 69), [int]($size*.006)); $ringPen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash; $graphics.DrawEllipse($ringPen, $center-[int]($size*.295), $center-[int]($size*.295), [int]($size*.59), [int]($size*.59))
  $glow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(45, 255, 85, 70))
  $graphics.FillEllipse($glow, $center-$bombR-18, $center-$bombR-18, ($bombR+18)*2, ($bombR+18)*2)
  $bombBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush([System.Drawing.Rectangle]::new($center-$bombR, $center-$bombR, $bombR*2, $bombR*2), [System.Drawing.Color]::FromArgb(255, 255, 117, 102), [System.Drawing.Color]::FromArgb(255, 181, 31, 53), 45)
  $graphics.FillEllipse($bombBrush, $center-$bombR, $center-$bombR, $bombR*2, $bombR*2)
  $outline = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(210, 255, 208, 197), [int]($size*.012))
  $graphics.DrawEllipse($outline, $center-$bombR, $center-$bombR, $bombR*2, $bombR*2)
  $fusePen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 255, 177, 153), [int]($size*.018))
  $fusePen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round; $fusePen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
  $graphics.DrawLine($fusePen, [int]($size*.65), [int]($size*.22), [int]($size*.72), [int]($size*.15)); $graphics.DrawLine($fusePen, [int]($size*.72), [int]($size*.15), [int]($size*.77), [int]($size*.10))
  $font = New-Object System.Drawing.Font('Arial', [int]($size*.16), [System.Drawing.FontStyle]::Bold)
  $textBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 255, 246, 242))
  $format = New-Object System.Drawing.StringFormat; $format.Alignment = [System.Drawing.StringAlignment]::Center; $format.LineAlignment = [System.Drawing.StringAlignment]::Center
  $graphics.DrawString('67', $font, $textBrush, [System.Drawing.RectangleF]::new(0, [int]($size*.43), $size, [int]($size*.18)), $format)
  if ($withWordmark) {
    $linePen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 255, 90, 69), [int]($size*.008)); $graphics.DrawLine($linePen, [int]($size*.32), [int]($size*.70), [int]($size*.68), [int]($size*.70))
    $brandFont = New-Object System.Drawing.Font('Microsoft YaHei', [int]($size*.065), [System.Drawing.FontStyle]::Bold); $subFont = New-Object System.Drawing.Font('Microsoft YaHei', [int]($size*.03), [System.Drawing.FontStyle]::Regular)
    $graphics.DrawString('役次元', $brandFont, $textBrush, [System.Drawing.RectangleF]::new(0, [int]($size*.75), $size, [int]($size*.09)), $format)
    $subBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 217, 154, 149)); $graphics.DrawString('数字炸弹', $subFont, $subBrush, [System.Drawing.RectangleF]::new(0, [int]($size*.84), $size, [int]($size*.06)), $format)
  }
  $graphics.Dispose(); $bg.Dispose(); $bombBrush.Dispose(); $glow.Dispose(); $outline.Dispose(); $fusePen.Dispose(); $font.Dispose(); $textBrush.Dispose(); $format.Dispose(); $gridPen.Dispose(); $ringPen.Dispose()
  return $bitmap
}

function Save-Scaled([System.Drawing.Bitmap]$bitmap, [string]$path, [int]$size) {
  $scaled = New-Object System.Drawing.Bitmap($size, $size); $g = [System.Drawing.Graphics]::FromImage($scaled); $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality; $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic; $g.DrawImage($bitmap, 0, 0, $size, $size); $g.Dispose(); $scaled.Save($path, [System.Drawing.Imaging.ImageFormat]::Png); $scaled.Dispose()
}

$logo = New-LogoBitmap 1024 $true; $logo.Save($source, [System.Drawing.Imaging.ImageFormat]::Png); $logo.Dispose()
$appIcon = New-LogoBitmap 1024 $false; $appIcon.Save($icon, [System.Drawing.Imaging.ImageFormat]::Png); $appIcon.Dispose()
$android = @{'mdpi'=48; 'hdpi'=72; 'xhdpi'=96; 'xxhdpi'=144; 'xxxhdpi'=192}; $base = [System.Drawing.Bitmap]::FromFile($icon)
foreach ($density in $android.Keys) { Save-Scaled $base (Join-Path $root "android\app\src\main\res\mipmap-$density\ic_launcher.png") $android[$density] }
$iosSizes = @{'Icon-App-20x20@1x.png'=20; 'Icon-App-20x20@2x.png'=40; 'Icon-App-20x20@3x.png'=60; 'Icon-App-29x29@1x.png'=29; 'Icon-App-29x29@2x.png'=58; 'Icon-App-29x29@3x.png'=87; 'Icon-App-40x40@1x.png'=40; 'Icon-App-40x40@2x.png'=80; 'Icon-App-40x40@3x.png'=120; 'Icon-App-60x60@2x.png'=120; 'Icon-App-60x60@3x.png'=180; 'Icon-App-76x76@1x.png'=76; 'Icon-App-76x76@2x.png'=152; 'Icon-App-83.5x83.5@2x.png'=167; 'Icon-App-1024x1024@1x.png'=1024}
$iosDir = Join-Path $root 'ios\Runner\Assets.xcassets\AppIcon.appiconset'; foreach ($name in $iosSizes.Keys) { Save-Scaled $base (Join-Path $iosDir $name) $iosSizes[$name] }; $base.Dispose()
