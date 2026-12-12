# Windows package candidate

This is an unpublished candidate. Confirm the version, publisher and license before submission. The release URL is reserved for a future upload.

Run `python build.py` with NSIS 3 on PATH. The executable is unsigned. Every rebuild updates the manifest hash. Keep the executable and manifests together.

Use a disposable Windows account with WinGet and run `./test.ps1` from PowerShell. The Windows workflow does this on a clean runner. It checks manifest validity, existing files, silent install, reinstall, registry entries and removal. It does not test Spotify rendering or a real upgrade between versions.

Before releasing, test with desktop Spotify and Spicetify using the default configuration path. The installer only copies the three theme files. Activate them using the manual commands in the repository README. Switch to another theme before uninstalling. Verify that Spotify reopens and the new theme works.

After approval, attach the tested executable to the matching GitHub release. Check the public URL and SHA-256, test installation from the local manifest with WinGet in a clean VM, then submit only the manifests tree to microsoft/winget-pkgs. Wait for acceptance before advertising the package.
