# ✨ AuraGlass — Spicetify Glassmorphism Theme

**AuraGlass** transforms Spotify into a modern **Apple Music / VisionOS Frosted Glass** experience with a live breathing album-art backdrop, automatic song color extraction, Apple Music style blurred lyrics, a fullscreen LP Vinyl Showcase mode, and an integrated **AuraGlass Studio** control panel.

![AuraGlass Preview](preview.png)

---

## 🌟 Key Features

- **🪟 True Frosted Glass UI**: Translucent glass panels with specular 1px borders (`user.css`) engineered to keep Spotify's native tooltips 100% functional.
- **🌊 Live Breathing Album Backdrop**: Dual-layer crossfading cover art background with an animated aurora mesh.
- **🎨 Dynamic Song Palette + 4 Presets + Custom Color Picker**: Automatically extracts the most vibrant color from the current song's cover art, or choose between `AuraGlass`, `FrostCyan`, `RoseQuartz`, `EmeraldMist`, or any custom hex color in real time.
- **🎤 Apple Music Style Lyrics**: Out-of-focus inactive lyrics that smoothly unblur, scale up, and glow in sync with the active verse.
- **🎬 Fullscreen Vinyl Showcase (`Alt + S`)**: Turns Spotify into a living-room screensaver with a spinning LP vinyl record (complete with concentric grooves), live clock, synchronized lyrics, and an interactive neon progress bar.
- **📊 Mini Neon Equalizer & VisionOS Card Spotlight**: 4-bar animated equalizer next to the current track title and mouse-tracking radial light on cards.
- **✨ Built-in AuraGlass Studio**: Customize blur, brightness, glass opacity, borders, fonts, and a built-in **Sleep Timer** directly from the top bar without editing code.

---

## 📦 Installation

### Windows preview

[Download the unsigned preview and check its SHA-256](https://github.com/musicallyivan/AuraGlass/releases/tag/v1.0.0-preview.1). Windows may warn about the unknown publisher. Install Spicetify first and move any existing manual AuraGlass folder outside Themes. After setup, run the activation commands on the release page.

WinGet can install Spicetify. AuraGlass itself is not yet listed. The [Windows workflow](https://github.com/musicallyivan/AuraGlass/actions/workflows/windows.yml) builds and tests the installer. See the [packaging guide](packaging/windows/README.md) for signing and WinGet validation.

### Via Spicetify Marketplace
1. Open **Spotify** and go to **Marketplace** → **Themes**.
2. Search for **AuraGlass** and click **Install**.

### Manual Installation
1. Copy the `AuraGlass` folder into your Spicetify `Themes` directory:
   - **Windows**: `%appdata%\spicetify\Themes\AuraGlass`
   - **Linux / macOS**: `~/.config/spicetify/Themes/AuraGlass`
2. Run the following commands in your terminal:
   ```powershell
   spicetify config current_theme AuraGlass color_scheme AuraGlass inject_css 1 replace_colors 1 inject_theme_js 1
   spicetify apply
   ```

## 💬 Ideas, bugs and contributions

AuraGlass is open to ideas and community contributions. If you find a bug, [open a bug report](https://github.com/musicallyivan/AuraGlass/issues/new?template=bug_report.yml). To request a feature or suggest an improvement, [share an idea](https://github.com/musicallyivan/AuraGlass/issues/new?template=feature_request.yml). Please search existing issues first so related feedback stays together.

Pull requests are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting one. For help using the theme, see [SUPPORT.md](SUPPORT.md). To report a security concern, follow [SECURITY.md](SECURITY.md).

## ♿ Accessibility and performance

AuraGlass supports keyboard focus, reduced motion preferences, and a Low Power Mode in AuraGlass Studio. Low Power Mode reduces background blur and decorative animation. Spotify and Spicetify update independently, so some selectors can change between Spotify versions; please include your Spotify and Spicetify versions in compatibility reports.

## 📄 License

AuraGlass source code is available under the [MIT License](LICENSE). Third-party artwork and trademarks shown in screenshots belong to their respective owners.

## Code signing policy

We plan to use [SignPath Foundation](https://signpath.org/) for future releases, subject to acceptance. The preview has no SignPath signature.

The [Windows preview](https://github.com/musicallyivan/AuraGlass/releases/tag/v1.0.0-preview.1) is unsigned. Check its SHA-256 against the release notes before installing. The [NSIS installer](packaging/windows/AuraGlass.nsi) copies the theme files into the current user's Spicetify folder and registers a Windows uninstaller. Switch themes before uninstalling from Windows Settings.

[Musically Ivan](https://github.com/musicallyivan) maintains the code, reviews external contributions and is responsible for approving signing requests. Only installer builds traceable to reviewed source in this repository are eligible for signing. Each signing request requires manual approval. Team members must use multi-factor authentication on GitHub and the signing service.

### Privacy

The installer operates locally and sends no telemetry. The theme saves preferences in local storage and loads cover images using URLs supplied by Spotify. Image requests may disclose the user's IP address to the image host. See [Spotify's privacy policy](https://www.spotify.com/legal/privacy-policy/). AuraGlass has no separate analytics service.
