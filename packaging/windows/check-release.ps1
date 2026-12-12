# Run inside the extracted signed artifact directory after publishing the stable release.
$ErrorActionPreference = 'Stop'
$manifest = @(Get-ChildItem manifests -Recurse -Filter '*.installer.yaml')
if ($manifest.Count -ne 1) { throw 'Expected one installer manifest' }
$name = 'AuraGlass-1.0.0-Setup.exe'
$url = "https://github.com/musicallyivan/AuraGlass/releases/download/v1.0.0/$name"
$hash = (Get-FileHash $name).Hash
foreach ($field in @("InstallerUrl: $url", "InstallerSha256: $hash")) {
  if (!(Select-String -LiteralPath $manifest[0].FullName -SimpleMatch $field)) {
    throw "Manifest does not match $field"
  }
}
& "$PSScriptRoot/verify.ps1" (Resolve-Path $name).Path
$temp = New-TemporaryFile
try {
  Invoke-WebRequest $url -OutFile $temp.FullName
  if ((Get-FileHash $temp.FullName).Hash -ne $hash) { throw 'Published asset differs' }
} finally {
  Remove-Item -LiteralPath $temp.FullName
}
winget validate --manifest $manifest[0].DirectoryName
if ($LASTEXITCODE) { throw 'WinGet validation failed' }
