# DB+ Toolkit — Changelog

All notable changes to DB+ Toolkit are documented here.
Format follows [Semantic Versioning](https://semver.org/): `vMAJOR.MINOR.PATCH`.

## [v1.0.3] - 2026-12-29

### Changed
- UXP-safe RC4 code obfuscation (runtime.obf.js + obfuscated WebView app.js, zero eval()). Master Spec upgrades: featureGate.js, Worker-proxied webhookNotifier.js, Mode 3 Batch Random Key Gen (2-500 keys, .txt/.csv, SHA-256 hashes), Mode 2 purchaseUrl, hashed Creator/Promo keys. Added free Lite Mode toggle (Settings > Performance) and solid neutral grey Matte background. Performance optimizations (cached rects, removed duplicate sweeps, 20fps silk cap). Fixed Create Pack / Upgrade / Export typing, duplicate modal guards, and 7 QA bugs.

## [v1.0.2] - 2026-12-28

### Fixed
- **Panel backend unreachable in installed build.** Manifest v5 requires `allowCodeGenerationFromStrings` inside `requiredPermissions` — the old top-level key was ignored, so the protected native bundle's `eval()` was blocked and the panel could never reach the backend. Permission moved to the right block; native loader now also exposes `require` to the decrypted bundle and surfaces boot errors in the fallback element.
- **Removed the studio right-click FREE/PRO toggle** from the tier badge — edition changes only through a real license key.
- Settings → System now has **Uninstall DB+ Toolkit**, which launches the bundled Inno uninstaller (removes files + PS.json registration, keeps packs/settings/licenses).

## [v1.0.1] - 2027-01-01

## New Features
- **Quick Canvas + Safe Guides (`+` menu):** 4 one-click guided canvas cards for both Free & PRO users — **Thumbnail HD** (`1920 × 1080 · 16:9`), **IG Portrait** (`1080 × 1350 · 4:5`), **YT Shorts** (`1080 × 1920 · 9:16`), and **Square Post** (`1080 × 1080 · 1:1`). Each creates real Photoshop safe-zone guides automatically.
- **30 Guided Social Canvas Presets:** Expanded safe-area guides across YouTube, Instagram, TikTok, X, LinkedIn, Facebook, Twitch, and Discord.
- **Centered Update & Announcement Popup:** Update notifications now open as a clean centered modal with **Update now** and **Later** controls.
- **Improved License Recovery:** Revoked, suspended, or expired keys stay visible in Settings so restored licenses resume smoothly without losing your setup.
- **Pause Animations Setting:** New **Pause animations** toggle in **Settings → System** pauses CPU/GPU animations while keeping the full Glass theme intact.
- **Offline Hugeicons Library:** Panel icons are bundled offline and Pack Builder includes icons directly inside exported and imported packs.

## Bug Fixes
- **Upgrade Modal Overlap Fixed:** Fixed `STEP 2 · ACTIVATE ONE-TIME KEY` label spacing above the license input and improved Hardware ID fit at `320px`.
- **Device Manager Close Button Fixed:** Fixed the circular close button hit area so it closes reliably on every click.
- **Canvas Presets Glass Backdrop Fixed:** Restored the proper frosted backdrop in Glass mode while keeping flat native styling in Lite Mode.
- **Lite Mode Light/Lightest Contrast Fixed:** Improved wordmark, link, and background contrast on light Photoshop themes.
- **Performance & Leak Fixes:** Added halftone wordmark dot caching, smoother WebGL pacing, listener cleanup, and background poll guards while keeping all visual effects intact.

## UI & Motion Polish
- **Fluid Morphing Tab Pill & Page Transitions:** Smooth gliding active pill inside the bottom dock, directional tab transitions, and native modal/overlay animations.
- **Redesigned Canvas Presets Modal:** Calm muted platform labels, subtle `Guides` pills, circular close button, single-row `BG` segmented control + `Safe guides` toggle, and single-row `W × H · PPI · Create` bar.
- **Natural Aspect-Ratio Images:** Store previews and announcement banners now render at their natural aspect ratio without cropping.
- **Header & Pill Alignment:** `PRO`/`FREE` badge, `Packs` capsule, `Select` button, and item count pill are aligned to a uniform `24px` height with centered text.

## [v1.0.0] - 2026-12-26

### Added
- Full Photoshop UXP WebView-only panel (`com.dbtoolkit.pack`) for PS 2026+.
- Dual layouts: **Glass** (`designcode`) and **Studio v2** (`studio`).
- 24 built-in themes + 14-color custom theme builder.
- Encrypted `.db` pack container (`BURNERDB2`: ChaCha20 + HMAC-SHA256) with AtomX-style import/export stage, drag-and-drop install, and custom version bump chips.
- Live **Generative Fill** integration (`Generate in PS`) via `syntheticFill` (`clio`).
- Commercial Gumroad + Cloudflare Worker + D1 license verification & Hardware ID seat binding (`https://db-toolkit-license.designsburnerofficial.workers.dev`).
- Live GitHub Updates, Announcements (YouTube thumbnails), **In-Panel Store** (`FAQ | Updates | Store`), and **Version History / Rollback** tab.
- **Ctrl+K** Quick Search Palette & Size Presets (`50%`, `75%`, `100%`, `150%`).
- Professional Inno Setup 6 Windows installer (`installer/DBToolkit.iss`, `tools/build-installer.ps1`) and automated release script (`tools/release.ps1`).
