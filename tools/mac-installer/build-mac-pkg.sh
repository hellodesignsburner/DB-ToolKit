#!/bin/bash
# DB+ Toolkit — Native macOS .pkg Wizard & .dmg Builder (runs on macOS / GitHub Actions macos-latest)
# Builds from an already-encrypted .ccx (ZERO source code required on runner).
# Usage:
#   bash build-mac-pkg.sh --ccx DB-Toolkit-v1.0.3.ccx --version 1.0.3 --out dist-mac
set -euo pipefail

CCX=""
VERSION="1.0.0"
OUT_DIR="dist-mac"
PLUGIN_ID="com.dbtoolkit.pack"
PLUGIN_NAME="DB+ Toolkit"
MIN_PS="24.4.0"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --ccx) CCX="$2"; shift 2 ;;
    --version) VERSION="$2"; shift 2 ;;
    --out) OUT_DIR="$2"; shift 2 ;;
    *) echo "Unknown arg: $1" >&2; exit 1 ;;
  esac
done

if [[ -z "$CCX" || ! -f "$CCX" ]]; then
  echo "Missing --ccx file: $CCX" >&2
  exit 1
fi

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

mkdir -p "$OUT_DIR" "$WORK/payload/$PLUGIN_ID" "$WORK/scripts" "$WORK/resources"

# 1. Extract encrypted .ccx payload (no source files, uxpAllowInspector=false already baked in)
unzip -q "$CCX" -d "$WORK/payload/$PLUGIN_ID"

# 2. Preinstall: detect Photoshop 2019-2027+ and log clearly
cat > "$WORK/scripts/preinstall" <<'PRE_EOF'
#!/bin/bash
HAS_COMPAT=0
HAS_OLD=0
for app in /Applications/Adobe\ Photoshop*/Adobe\ Photoshop*.app; do
  [ -d "$app" ] || continue
  PLIST="$app/Contents/Info.plist"
  [ -f "$PLIST" ] || continue
  VER=$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$PLIST" 2>/dev/null || echo "")
  [ -z "$VER" ] && continue
  MAJ=$(echo "$VER" | cut -d. -f1)
  MIN=$(echo "$VER" | cut -d. -f2)
  echo "Detected: $(basename "$app") (v$VER)"
  if [ "$MAJ" -gt 24 ] || { [ "$MAJ" -eq 24 ] && [ "${MIN:-0}" -ge 4 ]; }; then
    HAS_COMPAT=1
  else
    HAS_OLD=1
  fi
done
if [ "$HAS_COMPAT" -eq 0 ] && [ "$HAS_OLD" -eq 1 ]; then
  echo "WARNING: Only Photoshop 2019-2022 (< v24.4) detected. DB+ Toolkit requires Photoshop 2023 (v24.4) or newer." >&2
fi
exit 0
PRE_EOF
chmod 755 "$WORK/scripts/preinstall"

# 3. Postinstall: copy into user's UXP Plugins/External + register in PS.json with backup
cat > "$WORK/scripts/postinstall" <<POST_EOF
#!/bin/bash
set -e
PLUGIN_ID="$PLUGIN_ID"
PLUGIN_NAME="$PLUGIN_NAME"
VERSION="$VERSION"
MIN_PS="$MIN_PS"

USER_HOME="\$HOME"
if [ -n "\${USER:-}" ] && [ "\$USER" != "root" ] && [ -d "/Users/\$USER" ]; then
  USER_HOME="/Users/\$USER"
elif [ -n "\${SUDO_USER:-}" ] && [ -d "/Users/\$SUDO_USER" ]; then
  USER_HOME="/Users/\$SUDO_USER"
fi

SRC="/tmp/dbtoolkit-stage/\$PLUGIN_ID"
if [ ! -d "\$SRC" ]; then
  SRC="/var/tmp/dbtoolkit-stage/\$PLUGIN_ID"
fi
EXT_DIR="\$USER_HOME/Library/Application Support/Adobe/UXP/Plugins/External"
DEST_DIR="\$EXT_DIR/\$PLUGIN_ID"
PS_JSON="\$USER_HOME/Library/Application Support/Adobe/UXP/PluginsInfo/v1/PS.json"

mkdir -p "\$EXT_DIR" "\$(dirname "\$PS_JSON")"
rm -rf "\$DEST_DIR"
cp -R "\$SRC" "\$DEST_DIR"
rm -rf "\$SRC"

if [ -f "\$PS_JSON" ]; then
  cp "\$PS_JSON" "\$PS_JSON.dbtoolkit-backup-\$(date +%Y%m%d-%H%M%S)"
fi

python3 - "\$PS_JSON" "\$PLUGIN_ID" "\$PLUGIN_NAME" "\$VERSION" "\$MIN_PS" <<'PYEOF'
import json, os, sys
ps_json, pid, pname, ver, min_ps = sys.argv[1:6]
data = {"plugins": []}
if os.path.exists(ps_json):
    try:
        with open(ps_json, "r", encoding="utf-8") as f:
            raw = f.read().strip()
            if raw:
                data = json.loads(raw)
    except Exception:
        data = {"plugins": []}
plugins = [p for p in data.get("plugins", []) if isinstance(p, dict) and p.get("pluginId") not in (pid, pid + ".test")]
plugins.append({
    "hostMinVersion": min_ps,
    "name": pname,
    "path": f"\$localPlugins/External/{pid}",
    "pluginId": pid,
    "status": "enabled",
    "type": "uxp",
    "versionString": ver
})
data["plugins"] = plugins
with open(ps_json, "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2)
PYEOF

if [ -n "\${SUDO_USER:-}" ]; then
  chown -R "\$SUDO_USER" "\$DEST_DIR" "\$PS_JSON" 2>/dev/null || true
fi
exit 0
POST_EOF
chmod 755 "$WORK/scripts/postinstall"

# 4. Build component .pkg (installs temporarily to /var/tmp/dbtoolkit-stage, then postinstall moves to user home)
mkdir -p "$WORK/pkgroot/var/tmp/dbtoolkit-stage"
cp -R "$WORK/payload/$PLUGIN_ID" "$WORK/pkgroot/var/tmp/dbtoolkit-stage/$PLUGIN_ID"

pkgbuild \
  --root "$WORK/pkgroot" \
  --scripts "$WORK/scripts" \
  --identifier "$PLUGIN_ID.installer" \
  --version "$VERSION" \
  --install-location "/" \
  "$WORK/component.pkg"

# 5. Distribution XML + Welcome / Conclusion resources for native macOS wizard UI
cat > "$WORK/resources/welcome.html" <<WEL_EOF
<!doctype html><html><body style="font-family:-apple-system,Helvetica,sans-serif;font-size:13px;color:#222">
<h2>DB+ Toolkit V$VERSION</h2>
<p>This installer adds <b>DB+ Toolkit</b> to Adobe Photoshop on your Mac.</p>
<ul>
  <li>Compatible with <b>Photoshop 2023 (v24.4) – 2027+</b></li>
  <li>Your existing <code>.db</code> packs, themes, favorites, and license key stay safe</li>
  <li>On Photoshop 2023 (v24.x), <i>Generate in PS</i> stays disabled automatically; Copy Prompt works everywhere</li>
</ul>
<p>Close Adobe Photoshop before continuing for a clean reload.</p>
</body></html>
WEL_EOF

cat > "$WORK/resources/conclusion.html" <<CON_EOF
<!doctype html><html><body style="font-family:-apple-system,Helvetica,sans-serif;font-size:13px;color:#222">
<h2>DB+ Toolkit is installed!</h2>
<p>Restart Adobe Photoshop, then open:</p>
<p><b>Plugins → DB+ Toolkit</b></p>
<p style="color:#666;font-size:11px">Support: hello@designsburner.com · https://designsburner.com/</p>
</body></html>
CON_EOF

cat > "$WORK/distribution.xml" <<DIST_EOF
<?xml version="1.0" encoding="utf-8"?>
<installer-gui-script minSpecVersion="2">
  <title>DB+ Toolkit V$VERSION</title>
  <welcome file="welcome.html"/>
  <conclusion file="conclusion.html"/>
  <options customize="never" require-scripts="false" rootVolumeOnly="true" hostArchitectures="x86_64,arm64"/>
  <domains enable_anywhere="false" enable_currentUserHome="true" enable_localSystem="true"/>
  <choices-outline>
    <line choice="default">
      <line choice="$PLUGIN_ID"/>
    </line>
  </choices-outline>
  <choice id="default"/>
  <choice id="$PLUGIN_ID" visible="false">
    <pkg-ref id="$PLUGIN_ID.installer"/>
  </choice>
  <pkg-ref id="$PLUGIN_ID.installer" version="$VERSION" onConclusion="none">component.pkg</pkg-ref>
</installer-gui-script>
DIST_EOF

PKG_OUT="$OUT_DIR/DB-Toolkit-Setup-v${VERSION}-mac.pkg"
productbuild \
  --distribution "$WORK/distribution.xml" \
  --resources "$WORK/resources" \
  --package-path "$WORK" \
  "$PKG_OUT"

# Optional: sign & notarize automatically if Apple Developer ID secrets are provided in CI
if [[ -n "${APPLE_INSTALLER_CERT_IDENTITY:-}" ]]; then
  echo "Signing .pkg with Developer ID Installer..."
  productsign --sign "$APPLE_INSTALLER_CERT_IDENTITY" "$PKG_OUT" "${PKG_OUT}.signed"
  mv "${PKG_OUT}.signed" "$PKG_OUT"
fi

# 6. Wrap .pkg + README inside a clean compressed .dmg via hdiutil
DMG_STAGE="$WORK/dmg-stage"
mkdir -p "$DMG_STAGE"
cp "$PKG_OUT" "$DMG_STAGE/"
cat > "$DMG_STAGE/READ ME FIRST.txt" <<RME_EOF
DB+ Toolkit V$VERSION — macOS Installer

1. Right-click "DB-Toolkit-Setup-v${VERSION}-mac.pkg" -> Open -> Open
   (If unsigned, macOS asks once to confirm. Click "Open" to launch the wizard.)
2. Follow the installer wizard.
3. Restart Adobe Photoshop -> Plugins -> DB+ Toolkit.

Compatible with Adobe Photoshop 2023 (v24.4) – 2027+.
Support: hello@designsburner.com
RME_EOF

DMG_OUT="$OUT_DIR/DB-Toolkit-Setup-v${VERSION}-mac.dmg"
rm -f "$DMG_OUT"
hdiutil create \
  -volname "DB+ Toolkit V$VERSION" \
  -srcfolder "$DMG_STAGE" \
  -ov \
  -format UDZO \
  "$DMG_OUT"

echo "Built:"
ls -lh "$PKG_OUT" "$DMG_OUT"
shasum -a 256 "$PKG_OUT" "$DMG_OUT"
