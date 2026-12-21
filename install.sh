#!/usr/bin/env bash
set -e
bin="$HOME/.local/bin/er-switch"
apps="$HOME/.local/share/applications"
desk=$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")
install -Dm755 "$(dirname "$0")/er-switch" "$bin"
mkdir -p "$apps" "$desk"
cat > "$apps/er-switch.desktop" <<END
[Desktop Entry]
Type=Application
Name=Elden Ring
Exec="$bin"
Icon=steam_icon_1245620
Terminal=false
Categories=Game;
Actions=vanilla;modded;

[Desktop Action vanilla]
Name=Switch to Vanilla
Exec="$bin" vanilla

[Desktop Action modded]
Name=Switch to Coop
Exec="$bin" modded
END
install -m755 "$apps/er-switch.desktop" "$desk/"
echo "Installed. Run once with the version you're on now: $bin vanilla   or   $bin modded"
