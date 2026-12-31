<div align="center">
  <img src="assets/logo.svg" width="96" height="96" alt="Gemini Hakimi Theme Logo" />
  <h1>Gemini Hakimi Theme</h1>
  <p>A dual-mode (Dark + Light) UI theme plugin for <strong>Google Antigravity</strong><br/>100% Official Theme API · Zero Injection &amp; Tamper-Free · HD Static / 24fps Live / 16-bit Pixel</p>

  <p>
    <img src="https://img.shields.io/badge/Official%20API-100%25%20Native%20%C2%B7%20Zero%20Injection-6FE3B5?style=flat-square&labelColor=12111E" alt="100% Official Theme API" />
    <a href="https://github.com/biTQ-m/awesome-antigravity-plugins"><img src="https://img.shields.io/badge/Awesome-Antigravity%20Plugins-6366f1?style=flat-square&logo=google&logoColor=white" alt="Mentioned in Awesome Antigravity Plugins" /></a>
    <img src="https://img.shields.io/badge/Antigravity-Theme%20Plugin-9D82FF?style=flat-square" alt="Antigravity Theme Plugin" />
    <img src="https://img.shields.io/badge/Presets-3%20Pairs%20%C2%B7%206%20Themes-6E4EC9?style=flat-square" alt="3 Presets 6 Themes" />
    <img src="https://img.shields.io/badge/Contrast-WCAG%20AA-6FE3B5?style=flat-square&labelColor=12111E" alt="WCAG AA" />
    <a href="LICENSE"><img src="https://img.shields.io/badge/License-CC%20BY--NC--SA%204.0-FF759F?style=flat-square" alt="CC BY-NC-SA 4.0" /></a>
  </p>

  <p>
    <a href="README.md">简体中文</a> | <strong>English</strong>
    &nbsp;·&nbsp;
    <a href="#preview">Preview</a>
    &nbsp;·&nbsp;
    <a href="#safety">Safety</a>
    &nbsp;·&nbsp;
    <a href="#quick-install">Quick Install</a>
    &nbsp;·&nbsp;
    <a href="#presets">Presets</a>
    &nbsp;·&nbsp;
    <a href="#credits-and-license">Credits &amp; License</a>
  </p>
</div>

---

<a id="preview"></a>
## Preview

In-app screenshots are shown first, followed by all **3 presets × Dark & Light** bundled wallpapers and live animations (both Pixel and Live variants loop directly in your browser):

### In-App Screenshots (Google Antigravity)

| Dark HD Static (`Gemini Hakimi Dark`) | Light 16-bit Pixel (`Gemini Hakimi Pixel Light`) |
| :---: | :---: |
| <img src="docs/screenshots/app-dark-home.jpg" alt="Antigravity Dark Home Screenshot" width="100%" /><br/><sub>Home · Deep-space backdrop with translucent greeting pill &amp; composer</sub> | <img src="docs/screenshots/app-pixel-light-home.jpg" alt="Antigravity Pixel Light Home Screenshot" width="100%" /><br/><sub>Home · Lavender morning pixel nebula &amp; softly translucent cards</sub> |
| <img src="docs/screenshots/app-dark-chat.jpg" alt="Antigravity Dark Chat Screenshot" width="100%" /><br/><sub>Chat · Vector starlight `chatColumn` rails &amp; high-contrast typography</sub> | <img src="docs/screenshots/app-pixel-light-chat.jpg" alt="Antigravity Pixel Light Chat Screenshot" width="100%" /><br/><sub>Chat · Pixel-art `chatColumn` rails &amp; bottom-right companion safe zone</sub> |

### Home Wallpapers (Static & 16-bit Pixel)

| Dark Mode | Light Mode |
| :---: | :---: |
| <img src="assets/home-dark.webp" alt="Gemini Hakimi Dark Home" width="100%" /><br/><sub><strong>Gemini Hakimi</strong> · HD Static Home (16:9)</sub> | <img src="assets/home-light.webp" alt="Gemini Hakimi Light Home" width="100%" /><br/><sub><strong>Gemini Hakimi</strong> · HD Static Home (16:9)</sub> |
| <img src="assets/home-pixel-dark.webp" alt="Gemini Hakimi Pixel Dark Home" width="100%" /><br/><sub><strong>Gemini Hakimi Pixel</strong> · 16-bit Animated Pixel</sub> | <img src="assets/home-pixel-light.webp" alt="Gemini Hakimi Pixel Light Home" width="100%" /><br/><sub><strong>Gemini Hakimi Pixel</strong> · 16-bit Animated Pixel</sub> |

### Chat Companion Wallpapers (Static & 16-bit Pixel)

| Dark Mode | Light Mode |
| :---: | :---: |
| <img src="assets/chat-dark.webp" alt="Gemini Hakimi Dark Chat" width="100%" /><br/><sub><strong>Gemini Hakimi</strong> · 4:3 Static Companion (bottom-right safe zone)</sub> | <img src="assets/chat-light.webp" alt="Gemini Hakimi Light Chat" width="100%" /><br/><sub><strong>Gemini Hakimi</strong> · 4:3 Static Companion (bottom-right safe zone)</sub> |
| <img src="assets/chat-pixel-dark.webp" alt="Gemini Hakimi Pixel Dark Chat" width="100%" /><br/><sub><strong>Gemini Hakimi Pixel</strong> · 16-bit Lossless Animated Pixel Companion</sub> | <img src="assets/chat-pixel-light.webp" alt="Gemini Hakimi Pixel Light Chat" width="100%" /><br/><sub><strong>Gemini Hakimi Pixel</strong> · 16-bit Lossless Animated Pixel Companion</sub> |

### Gemini Hakimi Live (1080p 24fps Seamless Animated)

| Dark Live | Light Live |
| :---: | :---: |
| <img src="assets/home-dark-omni.webp" alt="Gemini Hakimi Live Dark Home" width="100%" /><br/><sub>Home · 16:9 Seamless Looping WebP</sub> | <img src="assets/home-light-omni.webp" alt="Gemini Hakimi Live Light Home" width="100%" /><br/><sub>Home · 16:9 Seamless Looping WebP</sub> |
| <img src="assets/chat-dark-omni.webp" alt="Gemini Hakimi Live Dark Chat" width="100%" /><br/><sub>Chat · 4:3 Seamless Looping Companion</sub> | <img src="assets/chat-light-omni.webp" alt="Gemini Hakimi Live Light Chat" width="100%" /><br/><sub>Chat · 4:3 Seamless Looping Companion</sub> |

> Note: The three sections above show the bundled wallpaper and animation assets directly. Install the theme to enjoy the full palette, softly translucent cards, and `chatColumn` rails shown in the in-app screenshots at the top.

---

<a id="safety"></a>
## Safety (100% Official Theme API)

- **100% Official Theme Plugin Schema**: Contains only declarative `plugin.json`, `themes/*.json` (JSONC theme configs), and `assets/` media files loaded natively by Antigravity's built-in plugin engine.
- **Zero Client Modification or Injection**: Never patches the Antigravity app bundle, injects CSS/JS, hooks processes, or breaks code signing—app updates keep working cleanly.
- **Zero Runtime Code &amp; Account-Safe**: No executable scripts and no network calls; never touches tokens, API requests, authentication, or model quotas, so you can use it safely without ban risk.
- **Fully Auditable &amp; One-Click Revert**: Everything is plain-text open source. Switch back to `Default` anytime in **Settings > Appearance > Preset**, or delete the plugin folder to uninstall completely.

---

<a id="quick-install"></a>
## Quick Install

### Option 1: Ask Antigravity to Install It (Easiest · Recommended)

Simply paste this prompt into an Antigravity chat and let the agent fetch and install the plugin for you:

```text
Please install this Google Antigravity theme plugin for me: https://github.com/DanLanEX/gemini-hakimi-theme
Try `agy plugin install` first; if that fails, download the latest Release ZIP (or clone the repo) and install it into `~/.gemini/config/plugins/gemini-hakimi-theme/`.
```

### Option 2: Antigravity CLI (Cross-Platform)

```bash
agy plugin install https://github.com/DanLanEX/gemini-hakimi-theme
```

### Option 3: macOS / Linux (Validate &amp; Sync Script)

```bash
git clone https://github.com/DanLanEX/gemini-hakimi-theme.git
cd gemini-hakimi-theme
./scripts/sync.sh
```

`scripts/sync.sh` validates `plugin.json`, the icon, all 6 JSONC themes, and every wallpaper asset before syncing into `~/.gemini/config/plugins/gemini-hakimi-theme/`.

<details>
  <summary><strong>Option 4: Windows (PowerShell Manual Copy)</strong></summary>
  <br/>

```powershell
git clone https://github.com/DanLanEX/gemini-hakimi-theme.git
cd gemini-hakimi-theme
$target = "$env:USERPROFILE\.gemini\config\plugins\gemini-hakimi-theme"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item -Force plugin.json, README.md $target
Copy-Item -Recurse -Force themes, assets $target
```

> Note: Antigravity requires wallpaper assets to be regular files inside the plugin directory (external symlinks are ignored). Always install by copying/syncing.

</details>

### Apply &amp; Switch

1. Open **Customizations / Plugins**, locate **Gemini Hakimi Theme**, and click **Apply** on any theme card (refresh or restart the desktop app if the new emblem or display name does not appear immediately).
2. Switch between the 3 paired presets or revert to `Default` anytime under **Settings > Appearance > Preset**.

---

<a id="presets"></a>
## Presets

| Preset Label | Style | `home` Wallpaper | `chat` Wallpaper | `chatColumn` Overlay |
| :--- | :--- | :--- | :--- | :--- |
| **`Gemini Hakimi`** | HD Static | `16:9` static WebP | `4:3` static WebP | Static starlight-stitch SVG |
| **`Gemini Hakimi Live`** | HD Animated | `1080p` seamless looping WebP | `4:3` seamless looping WebP | Animated meteor-rail SVG |
| **`Gemini Hakimi Pixel`** | Pixel Animated | 16-bit lossless blinking/tail-wagging (`pixelated`) | 16-bit lossless blinking/tail-wagging (`pixelated`) | Crisp pixel-art SVG (`crispEdges`) |

## Highlights

- **Dark Mode**: Background `#12111E` · Primary `#9D82FF` · Text `#ECE9FA` · Heterochromia accents `#FF759F` / `#F7C86A`.
- **Light Mode**: Background `#F7F5FD` · Primary `#6E4EC9` · Text `#241E3D` · Accents `#C42562` / `#9E6300`.
- **Balanced Translucent Cards + Fallback**: `card` uses subtle translucency (Dark `#1A182BCC` ≈ `80%`, Light `#FFFFFFD6` ≈ `84%`) across composer, bubbles, and popovers, while `cardStrong` stays opaque (`#201D36` / `#FFFFFF`) when **Strong contrast** is enabled.
- **WCAG AA Readability**: Body text, primary buttons, inline code, links, and all 18 Prism syntax tokens pass contrast checks.
- **Original Badge &amp; Occlusion-Safe Layout**: Hand-authored `assets/logo.svg` emblem; `home` avoids the centered greeting pill, `chat` keeps the left/center clean, and `chatColumn` rails stay inside the left `3rem` gutter with `@media (prefers-reduced-motion: reduce)` fallbacks.

<details>
  <summary><strong>Expand: Repository Structure</strong></summary>
  <br/>

```text
gemini-hakimi-theme/
├── plugin.json                             # Plugin manifest (logo, author, repo URLs)
├── themes/                                 # 6 JSONC theme files (3 Dark/Light pairs)
│   ├── gemini-hakimi-{dark,light}.json     # HD static
│   ├── gemini-hakimi-live-{dark,light}.json  # HD animated
│   └── gemini-hakimi-pixel-{dark,light}.json # 16-bit pixel animated
├── assets/                                 # 19 runtime assets
│   ├── logo.svg                            # Hand-authored vector emblem
│   ├── home-{dark,light}.webp              # 16:9 static Home wallpapers
│   ├── chat-{dark,light}.webp              # 4:3 static Chat wallpapers
│   ├── chat-column-static-{dark,light}.svg # Static starlight-stitch overlays
│   ├── home-{dark,light}-omni.webp         # 16:9 seamless looping Home wallpapers
│   ├── chat-{dark,light}-omni.webp         # 4:3 seamless looping Chat wallpapers
│   ├── chat-column-{dark,light}.svg        # Animated meteor-rail overlays
│   ├── home-pixel-{dark,light}.webp        # 16-bit pixel animated Home wallpapers
│   ├── chat-pixel-{dark,light}.webp        # 16-bit pixel animated Chat wallpapers
│   └── chat-column-pixel-{dark,light}.svg  # 16-bit pixel reading-column overlays
├── docs/
│   └── screenshots/                        # In-app README screenshots (excluded from plugin sync)
├── scripts/
│   └── sync.sh                             # Validation & local install script
├── LICENSE                                 # Official CC BY-NC-SA 4.0 full legal text
├── NOTICE                                  # Attribution, AI-assisted & takedown notice
├── README.md                               # Chinese README (primary)
└── README_EN.md                            # English README (this file)
```

</details>

---

<a id="credits-and-license"></a>
## Credits &amp; License

- **Original Character Design &amp; Copyright**: **ZipZipPipe** (Bilibili UID: `4168597`).
- **Standardized Character Reference**: [lmy414/ai-chan-sheets](https://github.com/lmy414/ai-chan-sheets) (`10_Gemini娘`, **CC BY-NC-SA 4.0**).
- **License**: Distributed under **[CC BY-NC-SA 4.0](LICENSE)** (Attribution · NonCommercial · ShareAlike). See **[NOTICE](NOTICE)** for full terms. **No commercial use is permitted.**
- **AI-Assisted Fan Work**: Wallpapers and certain animations are AI-assisted non-commercial fan works based on the publicly shared character sheets. `assets/logo.svg` and `assets/chat-column-*.svg` are hand-authored original SVGs.
- **Takedown Requests**: If the original creator or any rights holder has concerns about content or attribution, please open an issue at [GitHub Issues](https://github.com/DanLanEX/gemini-hakimi-theme/issues) and we will address or remove it promptly.
- **Non-Affiliation**: Unofficial community fan theme; not affiliated with, authorized by, or endorsed by Google / Gemini or the original artist.

<p align="center">
  <sub>If Hakimi brings a smile to your coding sessions, feel free to leave a ⭐ Star or open an <a href="https://github.com/DanLanEX/gemini-hakimi-theme/issues">Issue</a>!</sub>
</p>
