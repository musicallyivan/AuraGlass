"""Build the Windows installer and bind the WinGet manifest to its exact bytes."""
import argparse
import hashlib
import os
from pathlib import Path
import subprocess

os.chdir(Path(__file__).resolve().parent)
version = "1.0.0"
package = "musicallyivan.AuraGlass"
repo = "https://github.com/musicallyivan/AuraGlass"
parser = argparse.ArgumentParser()
parser.add_argument("--signed", action="store_true", help="Package verified SignPath output")
args = parser.parse_args()
exe = Path(f"AuraGlass-{version}-Setup.exe")
if args.signed:
    signed = Path("signed") / exe
    subprocess.run(["pwsh", "-NoProfile", "-File", "verify.ps1", str(signed)], check=True)
    exe.write_bytes(signed.read_bytes())
else:
    subprocess.run(["makensis", "-V2", f"-DVERSION={version}", "AuraGlass.nsi"], check=True)
digest = hashlib.sha256(exe.read_bytes()).hexdigest().upper()
folder = Path("manifests/m/musicallyivan/AuraGlass") / version
folder.mkdir(parents=True, exist_ok=True)


def manifest(kind, suffix, fields):
    schema = f"https://aka.ms/winget-manifest.{kind.lower()}.1.10.0.schema.json"
    (folder / f"{package}{suffix}.yaml").write_text(
        f"# yaml-language-server: $schema={schema}\n"
        f"PackageIdentifier: {package}\nPackageVersion: {version}\n"
        f"{fields}\nManifestType: {kind}\nManifestVersion: 1.10.0\n",
        encoding="utf-8",
    )


manifest("version", "", "DefaultLocale: en-US")
manifest("defaultLocale", ".locale.en-US", f"""PackageLocale: en-US
Publisher: musicallyivan
PackageName: AuraGlass
PackageUrl: {repo}
License: MIT
LicenseUrl: {repo}/blob/main/LICENSE
PublisherUrl: https://github.com/musicallyivan
ShortDescription: Frosted glass theme for Spotify desktop with Spicetify.
Description: Installs the theme files in the default per-user Spicetify folder. Activate the theme using the commands in the project README.
Tags:
- spicetify
- spotify
- theme""")
manifest("installer", ".installer", f"""InstallerType: nullsoft
Scope: user
UpgradeBehavior: install
ProductCode: musicallyivan.AuraGlass
Dependencies:
  PackageDependencies:
  - PackageIdentifier: Spicetify.Spicetify
Installers:
- Architecture: x86
  InstallerUrl: {repo}/releases/download/v{version}/{exe.name}
  InstallerSha256: {digest}""")
