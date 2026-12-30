# DB+ Toolkit — Asset & Workflow Panel for Adobe Photoshop

Fast, clean, freemium asset manager plugin for **Adobe Photoshop 2023 (v24.4) – 2027+**.  
Import `.db` asset packs, preview and apply assets directly onto your canvas, copy/run AI prompts, and manage updates right inside Photoshop.

> **Free to download & use** on GitHub and Gumroad. Optional **PRO Lifetime** license key (one-time purchase, no subscription) unlocks themes, card editing, and the Pack Creator & Exporter.  
> **Docs:** [Changelog](CHANGELOG.md) · [Privacy Policy](PRIVACY.md) · [Security](SECURITY.md) · [Discord](https://discord.com/invite/XwPwMywABz)

---

## Download (v1.0.0)

Grab the latest verified release from **[Releases → v1.0.0](https://github.com/hellodesignsburner/DB-ToolKit/releases/tag/v1.0.0)**:

| Platform | File | Notes |
| --- | --- | --- |
| **Windows (Installer)** | `DB-Toolkit-Setup-v1.0.0-user.exe` | No admin rights needed. Auto-detects Photoshop version. |
| **Windows / macOS (1-Click)** | `DB-Toolkit-v1.0.0.ccx` | Double-click to install via Adobe Creative Cloud Desktop. |
| **macOS (Backup Zip)** | `DB-Toolkit-v1.0.0-mac.zip` | Includes `Install-Mac.command` & `Uninstall-Mac.command`. |
| **Checksums** | `SHA256.txt` | Verify file integrity before running. |

- **Optional PRO Lifetime License:** [designsburner.gumroad.com/l/db-toolkit](https://designsburner.gumroad.com/l/db-toolkit)
- **Official Burner+ Asset Pack:** [designsburner.gumroad.com/l/burnerplus](https://designsburner.gumroad.com/l/burnerplus)

---

## Installation

### Windows
1. Download `DB-Toolkit-Setup-v1.0.0-user.exe`.
2. Run the installer *(it is currently unsigned — if Windows SmartScreen appears, click **More info → Run anyway**)*.
3. Restart Adobe Photoshop → **Plugins → DB+ Toolkit**.
   - **No UXP Developer Tool or Developer Mode required.**
   - Your packs, themes, favorites, and license key are kept safe during future updates.

### macOS
> **Testing note:** The macOS build has **not yet been tested on a physical Mac**. If you test it on macOS, please share feedback in [Issues](https://github.com/hellodesignsburner/DB-ToolKit/issues) or [Discord](https://discord.com/invite/XwPwMywABz)!

- **Option 1 (Easiest):** Double-click `DB-Toolkit-v1.0.0.ccx` → Creative Cloud installs it automatically → restart Photoshop → **Plugins → DB+ Toolkit**.
- **Option 2 (Backup):** Extract `DB-Toolkit-v1.0.0-mac.zip` → Right-click `Install-Mac.command` → **Open → Open** *(macOS Gatekeeper asks once for unsigned scripts)* → restart Photoshop.

---

## Photoshop Compatibility

| Photoshop Version | Supported | Notes |
| --- | :---: | --- |
| **PS 2024 / 2025 / 2026 / 2027+ (v25.0+)** | ✅ Full | All features including **Generate in PS** (Generative Fill). |
| **PS 2023 (v24.4 – v24.x)** | ✅ Partial | All pack/asset/copy features work; **Generate in PS** is automatically disabled (Copy Prompt remains active). |
| **PS CC 2019 – 2022 (v20 – v23)** | ❌ No | Older Photoshop builds lack UXP WebView panel support. |

Both installers automatically detect your installed Photoshop version before installing.

---

## Privacy & Data Transparency

DB+ Toolkit is built to help designers — **not** to collect personal data.

**What DB+ Toolkit does NOT collect or touch:**
- No PC hostname, Windows/Mac username, MAC address, or hardware serial numbers.
- No Photoshop documents, layer names, images, file paths, or `.db` pack contents.
- No background clipboard reading, cookies, camera/mic, or screen capture.
- No Windows startup hooks, scheduled tasks, background services, or admin privileges.
- No raw license keys in telemetry, feedback, or crash info (only SHA-256 hashes).

**Minimal anonymous data used to run the plugin:**
- **Install count (every 12h max):** random generated ID (`DBT-XXXX-XXXX-XXXX`), tier (`free`/`pro`), plugin version, OS (`Windows`/`macOS`), and pack count.
- **License activation:** only when you click *Activate* (validated via Gumroad / Cloudflare Worker with a random `DBT-...` device ID).
- **Feedback form:** only when you click *Send* inside Help/Support.
- **Updates & Inbox:** read-only `GET` requests while the panel is open.

Want data removed? Email **hello@designsburner.com** with your Support Code (`Copy Support Info` inside Settings/Help).

---

## Free vs. PRO (One-Time Lifetime)

- **Free Tier:** Import `.db` packs, browse/search/preview, apply assets to canvas, Lite Mode, in-panel updates & inbox.
- **PRO Lifetime (one-time payment via Gumroad):** Custom themes & colors, card metadata editing, Pack Creator & 3-mode Exporter (Free / Gumroad / Random Keys), and **2 active devices** per key (self-serve unlink included).

---

## Support & Community

- **Discord:** [discord.com/invite/XwPwMywABz](https://discord.com/invite/XwPwMywABz)
- **Website:** [designsburner.com](https://designsburner.com/)
- **Email:** hello@designsburner.com
- **Verify downloads:** Run `certutil -hashfile <file> SHA256` (Windows) or `shasum -a 256 <file>` (macOS) and compare with `SHA256.txt`.

*Note: This repository contains only public release feeds, checksums, and compiled/obfuscated release installers — no secrets or private server keys are ever stored here.*
