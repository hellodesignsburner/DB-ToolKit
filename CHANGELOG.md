# DB+ Toolkit — Changelog

## v1.0.3 (2027-01-02)

### New Features
- **Print & Poster Presets:** Added a new **Print** category inside **Social & print presets** with real print dimensions & safe margins (**Movie Poster 27×40″**, **24×36″**, **18×24″**, **A3/A4/A5**, **US Letter Flyer**, **Business Card**, and **Album / Vinyl Cover**).
- **Artboard Toggle:** Added an **Artboard** toggle (default off) inside **Canvas Presets** to create any social, print, or custom document directly as a Photoshop Artboard.
- **Synced Safe Guides Toggle:** One clean **Safe guides / No guides** toggle in both the Quick Canvas menu and **Canvas Presets** modal updates all mini preview frames live and persists your preference.

### Improvements & Fixes
- **Canvas Presets Redesign:** Locked equal 2-column grid with uniform card heights, zero overflow, and a compact custom size bar.
- **Cleaner YouTube Thumbnail Guides:** Removed extra full-width timestamp guide lines on Thumbnail (1280×720) and Thumbnail HD (1920×1080) for clean 5% safe margins.
- **Persistent Style Previews:** Saved style previews now load instantly after restarting Photoshop/PC with a safe canvas fallback.
- **Smooth Style Preview Edges:** Added clean edge feathering on real transparent style previews and fixed fallback shape gradient rendering.
- **Lite Mode Color Harmony:** Refined Quick Canvas and **Canvas Presets** colors and contrast to match native Photoshop dark and light themes.
- **Cleaner Sheet & Menu Buttons:** Replaced clipped ... labels with crisp equal-width **Rename**, **Group**, **Category**, and **Delete** buttons.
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
- **Quick Canvas + Safe Guides (`+` menu):** 4 one-click guided canvas cards — **Thumbnail HD** (`1920 × 1080 · 16:9`), **IG Portrait** (`1080 × 1350 · 4:5`), **YT Shorts** (`1080 × 1920 · 9:16`), and **Square Post** (`1080 × 1080 · 1:1`). Each creates real Photoshop safe-zone guides automatically.
- **30 Guided Social Canvas Presets:** Expanded safe-area guides across YouTube, Instagram, TikTok, X, LinkedIn, Facebook, Twitch, and Discord.
- **Centered Update & Announcement Popup:** Update notifications now open as a clean centered modal with **Update now** and **Later** controls.
- **Pause Animations Setting:** New **Pause animations** toggle in **Settings → System** pauses animations while keeping the full Glass theme intact.
- **Offline Hugeicons Library:** Panel icons are bundled offline and Pack Builder includes icons directly inside exported and imported packs.

## Bug Fixes
- **Upgrade Modal Spacing Fixed:** Improved label spacing above the input field and cleaner Hardware ID fit at `320px`.
- **Device Manager Close Button Fixed:** Fixed the circular close button hit area so it closes reliably on every click.
- **Canvas Presets Glass Backdrop Fixed:** Restored the proper frosted backdrop in Glass mode while keeping flat native styling in Lite Mode.
- **Lite Mode Light/Lightest Contrast Fixed:** Improved wordmark, link, and background contrast on light Photoshop themes.
- **Performance & Leak Fixes:** Added halftone wordmark dot caching, smoother WebGL pacing, listener cleanup, and background poll guards while keeping all visual effects intact.

## UI & Motion Polish
- **Fluid Morphing Tab Pill & Page Transitions:** Smooth gliding active pill inside the bottom dock, directional tab transitions, and native modal/overlay animations.
- **Redesigned Canvas Presets Modal:** Calm muted platform labels, subtle `Guides` pills, circular close button, single-row `BG` segmented control + `Safe guides` toggle, and single-row `W × H · PPI · Create` bar.
- **Natural Aspect-Ratio Images:** Store previews and announcement banners now render at their natural aspect ratio without cropping.
- **Header & Pill Alignment:** Topbar badges, `Packs` capsule, `Select` button, and item count pill are aligned to a uniform `24px` height with centered text.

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
