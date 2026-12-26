#!/bin/sh
# Use a disposable home without talking to the running desktop.
set -eu
cd "$(dirname "$0")/.."
unset DISPLAY
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT
export HOME="$work/test user"
mkdir -p "$HOME/.config/gtk-3.0" "$HOME/.config/cocon" "$HOME/.config/openbox"
cp /etc/xdg/openbox/rc.xml "$HOME/.config/openbox/"
echo '/* existing rule */' > "$HOME/.config/gtk-3.0/gtk.css"
printf '[desktop]\nwallpaper=/prior.jpg\n[files]\nview=grid\n' > "$HOME/.config/cocon/files.conf"
cp -R "$HOME/.config" "$work/before"
sh install.sh
cmd="$HOME/.local/bin/aurora"
installed="$HOME/.local/share/aurora2050-theme"
for f in LICENSE LICENSE-MIT LICENSING.md themes/SLITAZ-COPYING; do cmp "$f" "$installed/$f"; done
grep -Fq "Permission is hereby granted" "$installed/LICENSE-MIT"
grep -Fq "GNU GENERAL PUBLIC LICENSE" "$installed/LICENSE"
if sh install.sh 2>/dev/null; then exit 1; fi
for palette in dark light dark; do
    "$cmd" "$palette"
    case $palette in
        dark) mode=Dark; icons=Aurora2050 ;;
        light) mode=Light; icons=Aurora2050-Light ;;
    esac
    grep -Fxq "gtk-icon-theme-name=$icons" "$HOME/.config/gtk-3.0/settings.ini"
    grep -Fq "<name>Aurora2050-$mode</name>" "$HOME/.config/openbox/rc.xml"
    grep -Fxq 'view=grid' "$HOME/.config/cocon/files.conf"
    test "$(grep -c '^@import' "$HOME/.config/gtk-3.0/gtk.css")" -eq 1
    for icon in folder folder-open user-desktop inode-directory; do
        test -s "$HOME/.icons/SliTaz-$mode-Icons/scalable/status/$icon.svg"
    done
done
if sh install.sh uninstall 2>/dev/null; then exit 1; fi
"$cmd" restore
diff -r "$work/before" "$HOME/.config"
test ! -e "$HOME/.gtkrc-2.0"
sh install.sh uninstall
test ! -L "$cmd"
test -z "$(find "$HOME/.icons" "$HOME/.themes" -type l)"
echo 'Smoke test passed.'
