#!/usr/bin/env bash
# ══════════════════════════════════════════════
#  VOID Conky Theme — Installer
#  AlagrApHY Studios — Zero Edition
#   if you have less cpus comment the extra ones
# ══════════════════════════════════════════════
set -e
THEME="$HOME/.config/conky/void"

echo "// installing VOID theme..."

mkdir -p "$THEME/images"
cp conkyrc "$HOME/.conkyrc"
cp *.png "$THEME/images/"

# Patch the IMG variable into the conkyrc
sed -i "s|\$IMG|$THEME/images|g" "$HOME/.conkyrc"

echo "// fonts..."
# Try to install Hack as fallback monospace
sudo apt-get install -y fonts-hack-ttf 2>/dev/null || true
echo ""
echo "  Recommended font: Recursive Mono Casual Static"
echo "  Download: https://www.recursive.design"
echo "  Install .ttf to ~/.local/share/fonts/ then run: fc-cache -fv"
echo ""
echo "  Fallback: edit ~/.conkyrc and replace"
echo "  'Recursive Mono Casual Static' → 'Hack' or 'JetBrains Mono'"
echo ""

echo "// network interface check..."
echo "  Detected interfaces:"
ip -o link show | awk -F': ' '{print "  " $2}'
echo "  Edit ~/.conkyrc — replace 'enp27s0' / 'enp5s0' with yours"
echo ""

echo "// launching..."
pkill conky 2>/dev/null || true
sleep 1
conky -c "$HOME/.conkyrc" &
echo "// VOID is running."
