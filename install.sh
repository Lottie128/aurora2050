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
        cp -R aurora themes icons glass cocon.css Refraction.jpg LICENSE README.md "$root/"
        chmod +x "$root/aurora" "$root/glass/lean" "$root/glass/full"
        action=install
        links
        echo "Installed. Run ~/.local/bin/aurora dark or ~/.local/bin/aurora light."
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
    *) echo "Usage: sh install.sh [install|uninstall]" >&2; exit 2 ;;
esac
