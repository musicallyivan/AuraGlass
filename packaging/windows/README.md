# Windows installer and WinGet

The [preview](https://github.com/musicallyivan/AuraGlass/releases/tag/v1.0.0-preview.1) is unsigned. The checked-in manifests are development examples. Their stable download URL is reserved and their digest must change after signing.

## Build and test

Run `python build.py` with NSIS 3 on PATH. Use a disposable Windows account with WinGet to run `./test.ps1`. The Windows workflow checks the manifest, verifies that a manual installation is preserved, tests silent installation and reinstallation, checks file hashes and tests removal. A reinstall does not test upgrades between versions or Spotify rendering.

## Configure signing after acceptance

1. Connect the official repository through the SignPath GitHub integration. Limit the signing policy to reviewed main builds from the Windows installer workflow. Require manual approval and MFA.
2. Configure the default artifact as a ZIP with one AuraGlass installer at the root. Require product AuraGlass and the release version, sign the executable with timestamping and preserve its name. Confirm the certificate name before signing.
3. In GitHub Actions settings add repository variables `SIGNPATH_ORGANIZATION_ID`, `SIGNPATH_PROJECT_SLUG` and `SIGNPATH_SIGNING_POLICY_SLUG`. Store the submitter token in the Actions secret `SIGNPATH_API_TOKEN`. Never give the submitter approval rights.
4. Run Windows installer on main with the sign option. Approve the reviewed request in SignPath. Confirm the exact publisher and update the code signing policy and download page with the foundation attribution only after acceptance.

## Stable release

Download the AuraGlass-signed-WinGet artifact. The job checks Authenticode, timestamp, publisher and version before regenerating manifests from the signed bytes. Test in Spotify with the default Spicetify path. Publish that exact executable as the v1.0.0 release asset without rebuilding it.

From the extracted artifact directory run the repository script `packaging/windows/check-release.ps1` by absolute path. It verifies the public download against the signed file and manifest. On a clean Windows VM test `winget install --manifest manifests/m/musicallyivan/AuraGlass/1.0.0` and uninstallation. Submit only the generated manifests to microsoft/winget-pkgs after those checks pass. Wait for acceptance before advertising the package.
