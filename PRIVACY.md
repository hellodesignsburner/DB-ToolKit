# Privacy Policy — DB+ Toolkit

Last updated: **December 30, 2026**

DB+ Toolkit is built for designers — we keep data collection strictly minimal and transparent.

## Data DB+ Toolkit Does NOT Collect
- Computer hostname, Windows/macOS username, MAC address, or hardware serial numbers.
- Photoshop documents, layer names, image previews, local file paths, or `.db` pack contents.
- Background clipboard contents, browser cookies, camera/mic, or screenshots.
- Raw license keys in telemetry, feedback, or support logs (only SHA-256 hashes).

## Minimal Data Sent to Our Server
| Action | Fields Sent | Frequency |
| --- | --- | --- |
| **Install telemetry** | Random `DBT-XXXX-XXXX-XXXX` ID, tier (`free`/`pro`), version, OS (`Windows`/`macOS`), pack count | Max once per 12 hours |
| **License activation** | Entered license key (verified server-side with Gumroad), random `DBT-` device ID, generic label (`Windows · Photoshop` / `macOS · Photoshop`) | Only when you click *Activate* |
| **Pack export (PRO)** | Pack name, version, licensing mode, asset count, approx size, hashed creator license | Only when you export a pack |
| **Feedback / Bug report** | Category, your message, version, OS, masked key hash, random device ID, last error code | Only when you click *Send* |
| **Update & Inbox checks** | Standard read-only `GET` requests (no personal data) | While the panel is open |

IP addresses are hashed server-side for rate limiting and abuse prevention only.

## Local Storage & Uninstalling
- Preferences, packs, and encrypted license state stay locally inside Adobe UXP storage on your machine.
- Neither the Windows installer nor the macOS script installs background services, scheduled tasks, or startup hooks.

## Data Deletion & Contact
To request deletion of any license/telemetry/feedback record, email **hello@designsburner.com** with your Support Code (`Copy Support Info` inside Settings/Help).
