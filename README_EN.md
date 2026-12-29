<div align="center">
  <img src="assets/logo.svg" width="96" height="96" alt="Gemini Hakimi Theme Logo" />
  <h1>Gemini Hakimi Theme</h1>
  <p>A dual-mode (Dark + Light) UI theme plugin for <strong>Google Antigravity</strong><br/>HD Static · 1080p Seamless Animated · 16-bit Animated Pixel · Soft Translucent Cards</p>

  <p>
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

Lightweight previews load first (`~200 KB` total; pixel variants animate live with blinking and tail-wagging):

| Dark Mode | Light Mode |
| :---: | :---: |
| <img src="assets/home-dark.webp" alt="Gemini Hakimi Dark Home" width="100%" /><br/><sub><strong>Gemini Hakimi</strong> · HD Static Home (16:9)</sub> | <img src="assets/home-light.webp" alt="Gemini Hakimi Light Home" width="100%" /><br/><sub><strong>Gemini Hakimi</strong> · HD Static Home (16:9)</sub> |
| <img src="assets/home-pixel-dark.webp" alt="Gemini Hakimi Pixel Dark Home" width="100%" /><br/><sub><strong>Gemini Hakimi Pixel</strong> · 16-bit Animated Pixel</sub> | <img src="assets/home-pixel-light.webp" alt="Gemini Hakimi Pixel Light Home" width="100%" /><br/><sub><strong>Gemini Hakimi Pixel</strong> · 16-bit Animated Pixel</sub> |

<details>
  <summary><strong>Expand: Chat Wallpaper Previews (Static &amp; 16-bit Pixel)</strong></summary>
  <br/>
  <table>
    <tr>
      <th align="center">Dark Mode</th>
      <th align="center">Light Mode</th>
    </tr>
    <tr>
      <td align="center"><img src="assets/chat-dark.webp" alt="Gemini Hakimi Dark Chat" width="100%" /><br/><sub>4:3 Static Companion (bottom-right safe zone)</sub></td>
      <td align="center"><img src="assets/chat-light.webp" alt="Gemini Hakimi Light Chat" width="100%" /><br/><sub>4:3 Static Companion (bottom-right safe zone)</sub></td>
    </tr>
    <tr>
      <td align="center"><img src="assets/chat-pixel-dark.webp" alt="Gemini Hakimi Pixel Dark Chat" width="100%" /><br/><sub>16-bit Lossless Animated Pixel Companion</sub></td>
      <td align="center"><img src="assets/chat-pixel-light.webp" alt="Gemini Hakimi Pixel Light Chat" width="100%" /><br/><sub>16-bit Lossless Animated Pixel Companion</sub></td>
    </tr>
  </table>
</details>

<details>
  <summary><strong>Expand: Gemini Hakimi Live 24fps HD Animated Previews (~3.5 MB each, lazy-loaded)</strong></summary>
  <br/>
  <table>
    <tr>
      <th align="center">Dark Live</th>
      <th align="center">Light Live</th>
    </tr>
    <tr>
      <td align="center"><img src="assets/home-dark-omni.webp" alt="Gemini Hakimi Live Dark Home" width="100%" /><br/><sub>Home · 16:9 Seamless Looping WebP</sub></td>
      <td align="center"><img src="assets/home-light-omni.webp" alt="Gemini Hakimi Live Light Home" width="100%" /><br/><sub>Home · 16:9 Seamless Looping WebP</sub></td>
    </tr>
    <tr>
      <td align="center"><img src="assets/chat-dark-omni.webp" alt="Gemini Hakimi Live Dark Chat" width="100%" /><br/><sub>Chat · 4:3 Seamless Looping Companion</sub></td>
      <td align="center"><img src="assets/chat-light-omni.webp" alt="Gemini Hakimi Live Light Chat" width="100%" /><br/><sub>Chat · 4:3 Seamless Looping Companion</sub></td>
    </tr>
  </table>
</details>

> Note: These show the bundled wallpaper and animation assets directly. Install the theme and open **New chat** or a conversation in Antigravity to see the full palette, softly translucent cards, and animated `chatColumn` rails.

---

<a id="quick-install"></a>
## Quick Install

### Option 1: Antigravity CLI (Recommended · Cross-Platform)

```bash
agy plugin install https://github.com/DanLanEX/gemini-hakimi-theme
```

### Option 2: macOS / Linux (Validate &amp; Sync Script)

```bash
git clone https://github.com/DanLanEX/gemini-hakimi-theme.git
cd gemini-hakimi-theme
./scripts/sync.sh
```

`scripts/sync.sh` validates `plugin.json`, the icon, all 6 JSONC themes, and every wallpaper asset before syncing into `~/.gemini/config/plugins/gemini-hakimi-theme/`.

<details>
  <summary><strong>Option 3: Windows (PowerShell Manual Copy)</strong></summary>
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
| **`Gemini Hakimi`** | HD Static | `16:9` static WebP | `4:3` static WebP | Animated meteor-rail SVG |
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
├── assets/                                 # 17 runtime assets
│   ├── logo.svg                            # Hand-authored vector emblem
│   ├── home-{dark,light}.webp              # 16:9 static Home wallpapers
│   ├── chat-{dark,light}.webp              # 4:3 static Chat wallpapers
│   ├── home-{dark,light}-omni.webp         # 16:9 seamless looping Home wallpapers
│   ├── chat-{dark,light}-omni.webp         # 4:3 seamless looping Chat wallpapers
│   ├── chat-column-{dark,light}.svg        # Animated meteor-rail overlays
│   ├── home-pixel-{dark,light}.webp        # 16-bit pixel animated Home wallpapers
│   ├── chat-pixel-{dark,light}.webp        # 16-bit pixel animated Chat wallpapers
│   └── chat-column-pixel-{dark,light}.svg  # 16-bit pixel reading-column overlays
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
