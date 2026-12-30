# Security

## Verify Downloads
You can verify any downloaded release file against **`SHA256.txt`** on the release page:

- **Windows (PowerShell):**
  ```powershell
  Get-FileHash .\DB-Toolkit-Setup-v1.0.0-user.exe -Algorithm SHA256
  ```
- **macOS (Terminal):**
  ```bash
  shasum -a 256 DB-Toolkit-v1.0.0.ccx DB-Toolkit-v1.0.0-mac.zip
  ```

## Reporting Issues
Found a security issue? Please email **hello@designsburner.com** before posting it publicly.
