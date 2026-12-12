# Run only in a clean Windows test account.
$ErrorActionPreference = 'Stop'
if ($env:OS -ne 'Windows_NT') { throw 'Windows required' }
trap {
  if ($env:GITHUB_ACTIONS) { Write-Host "::error::Line $($_.InvocationInfo.ScriptLineNumber) $($_.Exception.Message)" }
  break
}
Set-Location $PSScriptRoot
$theme = Join-Path $env:APPDATA 'spicetify\Themes\AuraGlass'
$key = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\musicallyivan.AuraGlass'
if ((Test-Path $theme) -or (Test-Path $key)) { throw 'Use a clean test account' }
$exe = Get-Item '.\AuraGlass-1.0.0-Setup.exe'
$folder = 'manifests/m/musicallyivan/AuraGlass/1.0.0'
$hash = (Get-FileHash $exe.FullName).Hash
if (!(Select-String -Path "$folder/*.installer.yaml" -SimpleMatch "InstallerSha256: $hash")) {
  throw 'Manifest hash mismatch'
}
$result = winget validate --manifest (Resolve-Path $folder).Path --disable-interactivity
if ($LASTEXITCODE) { throw "WinGet validation failed: $($result -join ' ')" }
$result

function Run-Setup($file, $expected) {
  $process = Start-Process -FilePath $file -ArgumentList '/S' -Wait -PassThru
  if ($process.ExitCode -ne $expected) { throw "Unexpected exit code: $($process.ExitCode)" }
}

# A manual installation must never be overwritten.
New-Item $theme -ItemType Directory -Force | Out-Null
Set-Content "$theme/user.css" 'manual'
Run-Setup $exe.FullName 1
if ((Get-Content "$theme/user.css") -ne 'manual') { throw 'Existing theme overwritten' }
Remove-Item "$theme/user.css"
[IO.Directory]::Delete($theme)

foreach ($pass in 1,2) {
  Run-Setup $exe.FullName 0
  if ((Get-ItemProperty $key).DisplayVersion -ne '1.0.0') { throw 'Registration failed' }
  foreach ($file in 'theme.js','user.css','color.ini') {
    if ((Get-FileHash "$theme/$file").Hash -ne (Get-FileHash "../../$file").Hash) {
      throw "Invalid installed file: $file"
    }
  }
}
Set-Content "$theme/custom.txt" 'keep'
Run-Setup "$theme/Uninstall.exe" 0
if ((Test-Path $key) -or ((Get-ChildItem $theme -Force).Name -join ',') -ne 'custom.txt') {
  throw 'Uninstall failed'
}
Remove-Item "$theme/custom.txt"
[IO.Directory]::Delete($theme)
