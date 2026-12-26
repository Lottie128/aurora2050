#!/bin/sh
# Install the theme for one user. Never replace a pre-existing theme or icon.
set -eu
cd "$(dirname "$0")"
root="$HOME/.local/share/aurora2050-theme"

links() {
    link aurora "$HOME/.local/bin/aurora"
    for mode in Light Dark; do
        icons=Aurora2050
        if [ "$mode" = Light ]; then icons=Aurora2050-Light; fi
        link "themes/Aurora2050-$mode" "$HOME/.themes/Aurora2050-$mode"
        link "icons/$icons" "$HOME/.icons/$icons"

        # Both native Cocon themes index scalable/status at sizes 8 through 512.
        dir="$HOME/.icons/SliTaz-$mode-Icons/scalable/status"
        for name in folder folder-open user-desktop inode-directory; do
            source=$name
            if [ "$name" = inode-directory ]; then source=folder; fi
            link "icons/$icons/scalable/places/$source.svg" "$dir/$name.svg"
        done
    done
}

link() {
    case "$action" in
        check)
            if [ -e "$2" ] || [ -L "$2" ]; then
                echo "Already exists: $2. No files changed." >&2
                exit 1
            fi
            test -e "$1"
            ;;
        install)
            mkdir -p "$(dirname "$2")"
            ln -s "$root/$1" "$2"
            ;;
        remove)
            if [ "$(readlink "$2" 2>/dev/null || :)" = "$root/$1" ]; then
                rm "$2"
            fi
            ;;
    esac
}

any_exists() {  # true if at least one of the given paths exists (unmatched globs stay literal and fail)
    for candidate in "$@"; do
        [ -e "$candidate" ] && return 0
    done
    return 1
}

preflight() {
    # Parts of a standard SliTaz Cocon install that Aurora builds on. Missing parts are reported, not hidden.
    # AURORA_SYSROOT lets the tests point this at a sample system.
    sys=${AURORA_SYSROOT:-}
    missing=""
    [ -d "$sys/usr/share/icons/SliTaz-Dark-Icons" ] && [ -d "$sys/usr/share/icons/SliTaz-Light-Icons" ] \
        || missing="$missing
  - the SliTaz-Dark-Icons and SliTaz-Light-Icons icon sets (app icons will fall back to plain ones)"
    any_exists "$sys"/usr/lib/gtk-2.0/*/engines/libclearlooks.so "$sys"/usr/lib/*/gtk-2.0/*/engines/libclearlooks.so \
        || missing="$missing
  - the GTK 2 Clearlooks engine (older GTK 2 apps will look plain)"
    any_exists "$sys"/usr/lib/gdk-pixbuf-2.0/*/loaders/*svg* "$sys"/usr/lib/*/gdk-pixbuf-2.0/*/loaders/*svg* \
        || missing="$missing
  - SVG image support (librsvg; without it the Aurora icons cannot be shown)"
    if [ -n "$missing" ]; then
        echo "Note: these parts of a standard SliTaz Cocon desktop were not found:$missing"
        echo "A full SliTaz Cocon install includes them. On a minimal install, add them with the package manager (tazpkg)."
        echo "Aurora is installed anyway; it will look right once they are present."
    fi
}

case "${1:-install}" in
    install)
        if [ -e "$root" ] || [ -L "$root" ]; then
            echo "Already exists: $root. No files changed." >&2
            exit 1
        fi
        action=check
        links
        mkdir -p "$HOME/.local/share"
        mkdir "$root"
        cp -R aurora themes icons glass cocon.css Refraction.jpg LICENSE LICENSE-MIT LICENSING.md README.md "$root/"
        chmod +x "$root/aurora" "$root/glass/lean" "$root/glass/full"
        action=install
        links
        echo "Installed. Run ~/.local/bin/aurora dark or ~/.local/bin/aurora light."
        preflight
        ;;
    uninstall)
        if [ ! -f "$root/aurora" ] || [ -L "$root" ]; then
            echo "No Aurora installation found at $root." >&2
            exit 1
        fi
        if [ -d "$HOME/.local/state/aurora2050/original" ]; then
            echo "Run ~/.local/bin/aurora restore before uninstalling." >&2
            exit 1
        fi
        saved=$(mktemp -d "$HOME/.local/share/aurora2050-removed.XXXXXX")
        action=remove
        links
        mv "$root" "$saved/"
        echo "Unlinked Aurora. The installed files were saved in $saved."
        ;;
    preflight) preflight ;;
    *) echo "Usage: sh install.sh [install|uninstall|preflight]" >&2; exit 2 ;;
esac
