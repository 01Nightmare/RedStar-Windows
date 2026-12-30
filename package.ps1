$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$output = Join-Path $root 'packages'
$stagingRoot = Join-Path ([IO.Path]::GetTempPath()) "redstar-windows-themes-$([guid]::NewGuid().ToString('N'))"
$buildOutput = Join-Path $stagingRoot 'packages'
New-Item -ItemType Directory -Force -Path $output, $buildOutput | Out-Null

$packages = @(
    @{ Theme = 'RedStar-Forge-Dark.theme'; Folder = 'RedStar-Forge-Dark'; Prefix = 'redstar-forge-dark' },
    @{ Theme = 'RedStar-Forge-Light.theme'; Folder = 'RedStar-Forge-Light'; Prefix = 'redstar-forge-light' },
    @{ Theme = 'RedStar-Dark.theme'; Folder = 'RedStar-Dark'; Prefix = 'redstar-dark' },
    @{ Theme = 'RedStar-Light.theme'; Folder = 'RedStar-Light'; Prefix = 'redstar-light' }
)

try {
    foreach ($package in $packages) {
    $name = [IO.Path]::GetFileNameWithoutExtension($package.Theme)
    $stage = Join-Path $stagingRoot $name
    $stageImages = Join-Path $stage "DesktopBackground\$($package.Folder)"
    New-Item -ItemType Directory -Force -Path $stageImages | Out-Null
    $themeContent = Get-Content (Join-Path $root $package.Theme) -Raw
    $themeContent = $themeContent -replace 'BrandImage=brand\\[^\r\n]+', "BrandImage=$($package.Folder).png"
    $themeContent = $themeContent -replace 'Wallpaper=wallpapers\\[^\r\n]+', "Wallpaper=DesktopBackground\$($package.Folder)\$($package.Prefix)-1.jpg"
    $themeContent = $themeContent -replace 'ImagesRootPath=wallpapers\\[^\r\n]+', "ImagesRootPath=DesktopBackground\$($package.Folder)"
    $themeContent = $themeContent -replace 'Item0Path=wallpapers\\[^\r\n]+', "Item0Path=DesktopBackground\$($package.Folder)\$($package.Prefix)-1.jpg"
    $themeContent = $themeContent -replace 'Item1Path=wallpapers\\[^\r\n]+', "Item1Path=DesktopBackground\$($package.Folder)\$($package.Prefix)-2.jpg"
    $themeContent = $themeContent -replace 'Item2Path=wallpapers\\[^\r\n]+', "Item2Path=DesktopBackground\$($package.Folder)\$($package.Prefix)-3.jpg"
    Set-Content (Join-Path $stage $package.Theme) $themeContent -Encoding ASCII
    Copy-Item (Join-Path $root "brand\$($package.Folder).png") $stage
    Copy-Item (Join-Path $root 'NOTICE.txt') $stage
    Copy-Item (Join-Path $root "wallpapers\$($package.Folder)\*.jpg") $stageImages
    Copy-Item (Join-Path $root "wallpapers\$($package.Folder)\*.jpg") $stage

    $ddf = Join-Path $stage "$name.ddf"
    @(
        '.OPTION EXPLICIT'
        '.Set Cabinet=on'
        '.Set Compress=on'
        '.Set CompressionType=LZX'
        '.Set CompressionMemory=21'
        '.Set CabinetFileCountThreshold=0'
        '.Set FolderFileCountThreshold=0'
        '.Set FolderSizeThreshold=0'
        '.Set MaxCabinetSize=0'
        '.Set MaxDiskSize=0'
        ".Set CabinetNameTemplate=$name.themepack"
        ".Set DiskDirectoryTemplate=$buildOutput"
        '.Set DestinationDir=.'
        $package.Theme
        $package.Folder + '.png'
        'NOTICE.txt'
        ".Set DestinationDir=DesktopBackground\$($package.Folder)"
        "$($package.Prefix)-1.jpg"
        "$($package.Prefix)-2.jpg"
        "$($package.Prefix)-3.jpg"
    ) | Set-Content -Encoding ASCII $ddf

        Push-Location $stage
        try {
            & makecab.exe /F $ddf | Out-Host
            if ($LASTEXITCODE -ne 0) {
                throw "makecab a échoué pour $name."
            }
        }
        finally {
            Pop-Location
        }
    }

    foreach ($package in $packages) {
        $name = [IO.Path]::GetFileNameWithoutExtension($package.Theme)
        $packagePath = Join-Path $buildOutput "$name.themepack"
        if (-not (Test-Path $packagePath) -or (Get-Item $packagePath).Length -eq 0) {
            throw "Le package généré est absent ou vide : $name.themepack"
        }
    }

    Copy-Item (Join-Path $buildOutput '*.themepack') $output -Force
    Get-ChildItem $output -Filter '*.themepack' |
        Where-Object { $_.Name -in ($packages | ForEach-Object { "$([IO.Path]::GetFileNameWithoutExtension($_.Theme)).themepack" }) } |
        Select-Object Name, Length
}
finally {
    Remove-Item $stagingRoot -Recurse -Force -ErrorAction SilentlyContinue
}
