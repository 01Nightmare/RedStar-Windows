param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('RedStar-Forge-Dark', 'RedStar-Forge-Light', 'RedStar-Dark', 'RedStar-Light')]
    [string]$Variant
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$themeFile = Join-Path $root "$Variant.theme"
$theme = Get-Content $themeFile -Raw
$wallpaperFolder = $Variant
$wallpaperPrefix = $Variant.ToLower()
$brandImage = "$Variant.png"

$themesRoot = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Themes'
$destination = Join-Path $themesRoot 'RedStar'
$sourceFolder = Join-Path $root "wallpapers\$wallpaperFolder"
$sourceBrandImage = Join-Path $root "brand\$brandImage"
$destinationFolder = Join-Path $destination $wallpaperFolder
$destinationBrandImage = Join-Path $destination $brandImage
$installedTheme = Join-Path $themesRoot "$Variant.theme"

if (-not (Test-Path $themeFile -PathType Leaf)) {
    throw "Fichier de thème introuvable : $themeFile"
}
if (-not (Test-Path $sourceFolder -PathType Container)) {
    throw "Dossier de wallpapers introuvable : $sourceFolder"
}
if (-not (Test-Path $sourceBrandImage -PathType Leaf)) {
    throw "Image de marque introuvable : $sourceBrandImage"
}
$wallpapers = Get-ChildItem $sourceFolder -Filter "$wallpaperPrefix-*.jpg" -File
if ($wallpapers.Count -ne 3) {
    throw "Trois wallpapers sont requis dans $sourceFolder ; $($wallpapers.Count) trouvé(s)."
}

New-Item -ItemType Directory -Force -Path $destinationFolder | Out-Null
Copy-Item (Join-Path $sourceFolder '*') $destinationFolder -Force
Copy-Item $sourceBrandImage $destinationBrandImage -Force
$firstWallpaper = Join-Path $destinationFolder "$wallpaperPrefix-1.jpg"
$theme = $theme -replace 'BrandImage=brand\\[^\r\n]+', "BrandImage=$destinationBrandImage"
$theme = $theme -replace 'Wallpaper=wallpapers\\[^\r\n]+', "Wallpaper=$firstWallpaper"
$theme = $theme -replace 'ImagesRootPath=wallpapers\\[^\r\n]+', "ImagesRootPath=$destinationFolder"
$theme = $theme -replace 'Item0Path=wallpapers\\[^\r\n]+', "Item0Path=$(Join-Path $destinationFolder "$wallpaperPrefix-1.jpg")"
$theme = $theme -replace 'Item1Path=wallpapers\\[^\r\n]+', "Item1Path=$(Join-Path $destinationFolder "$wallpaperPrefix-2.jpg")"
$theme = $theme -replace 'Item2Path=wallpapers\\[^\r\n]+', "Item2Path=$(Join-Path $destinationFolder "$wallpaperPrefix-3.jpg")"
Set-Content $installedTheme $theme -Encoding Unicode
& "$env:SystemRoot\System32\rundll32.exe" 'themecpl.dll,OpenThemeAction' $installedTheme
if ($LASTEXITCODE -ne 0) {
    throw "Windows n'a pas pu ouvrir le thème installé : $installedTheme"
}

Write-Host "Thème installé : $Variant"
