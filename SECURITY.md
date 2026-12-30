# Security Policy

## Verify Your Downloads
Always verify downloaded installers against **`SHA256.txt`** attached to each GitHub Release:

- **Windows (PowerShell):**
  ```powershell
  Get-FileHash .\DB-Toolkit-Setup-v1.0.0-user.exe -Algorithm SHA256
  ```
- **macOS (Terminal):**
  ```bash
  shasum -a 256 DB-Toolkit-v1.0.0.ccx DB-Toolkit-v1.0.0-mac.zip
  ```

## Security Practices
- Zero `eval()` / `new Function()` dynamic code execution (strictly Adobe UXP CSP compliant).
- WebView DevTools inspector disabled (`uxpAllowInspector="false"`) on public builds.
- No secrets, admin tokens, or private webhook URLs are embedded in client builds.
- No elevated admin rights required on Windows or macOS.

## Reporting a Vulnerability
If you find a security issue, please report it privately to **hello@designsburner.com** before opening a public issue.
