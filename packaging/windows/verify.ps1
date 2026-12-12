param([Parameter(Mandatory)][string]$Path)
$ErrorActionPreference = 'Stop'
$file = Get-Item -LiteralPath $Path
$signature = Get-AuthenticodeSignature -LiteralPath $file.FullName
if ($signature.Status -ne 'Valid' -or !$signature.TimeStamperCertificate) {
  throw 'Expected a trusted, timestamped Authenticode signature.'
}
$publisher = $signature.SignerCertificate.GetNameInfo('SimpleName', $false)
if ($publisher -ne 'SignPath Foundation') { throw "Unexpected publisher: $publisher" }
$info = $file.VersionInfo
if ($info.ProductName -ne 'AuraGlass' -or $file.Name -ne "AuraGlass-$($info.FileVersion)-Setup.exe") {
  throw 'Unexpected installer product or version.'
}
