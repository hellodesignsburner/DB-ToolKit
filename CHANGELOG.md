# Changelog

All notable releases of **DB+ Toolkit** are documented here.  
This project follows [Semantic Versioning](https://semver.org/).

## [1.0.0] — 2026-12-30

First public release of **DB+ Toolkit** for **Adobe Photoshop 2023 (v24.4) – 2027+**.

### Added
- **Asset Manager & `.db` Pack Support:** Import, browse, search, preview, favorite, and apply assets directly onto the active Photoshop canvas.
- **Photoshop Version Auto-Detection:** Windows installer and macOS script detect installed Photoshop versions (`CC 2019`–`2027+`) before installing.
- **Smart Generative AI Compatibility:** On Photoshop 2023 (`v24.x`), *Generate in PS* stays disabled automatically while *Copy Prompt* works everywhere. Full Generative Fill support on PS 2024 (`v25.0+`).
- **Lite Mode & Performance Tuning:** Built-in low-resource mode plus optimized runtime bundle (~73% smaller, zero `eval()`).
- **Live Updates & Inbox:** In-panel live notifications, manual refresh button, version history, and Support Info / Feedback modal.
- **Free & Optional PRO Lifetime License:** Core asset workflow is free. Optional one-time PRO Lifetime license via Gumroad unlocks themes, card metadata editing, and the Pack Creator (No Key / Gumroad / Random Keys) with 2 active devices.

### Security & Privacy
- WebView inspector locked (`uxpAllowInspector="false"`) on public builds.
- Device-bound encrypted local state (`DBSEC1`) and server-side license verification.
- Anonymous, minimal install telemetry only (random `DBT-` ID, tier, version, OS, pack count — max once per 12h). See [PRIVACY.md](PRIVACY.md).

### Known Testing Notes
- **Windows:** Tested on Adobe Photoshop 2026 (v27.x).
- **macOS (Untested):** The macOS build (`.ccx` and `-mac.zip`) has **not yet been tested on a physical Mac**. If you try it on macOS, please let us know how it works in [Issues](https://github.com/hellodesignsburner/DB-ToolKit/issues) or [Discord](https://discord.com/invite/XwPwMywABz)!
