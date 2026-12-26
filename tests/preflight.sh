#!/bin/sh
# The prerequisite check finds parts in either library layout and reports only what is really missing.
set -eu
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT
fixture() {  # name libdir
    r="$work/$1"
    mkdir -p "$r/usr/share/icons/SliTaz-Dark-Icons" "$r/usr/share/icons/SliTaz-Light-Icons" \
             "$r/$2/gtk-2.0/2.10.0/engines" "$r/$2/gdk-pixbuf-2.0/2.10.0/loaders"
    : > "$r/$2/gtk-2.0/2.10.0/engines/libclearlooks.so"
    : > "$r/$2/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so"
}
fixture single usr/lib
fixture multiarch usr/lib/x86_64-linux-gnu
mkdir -p "$work/absent"
for layout in single multiarch; do
    out=$(AURORA_SYSROOT="$work/$layout" sh install.sh preflight)
    [ -z "$out" ] || { echo "FAIL ($layout layout): reported missing parts that are installed:"; echo "$out"; exit 1; }
done
out=$(AURORA_SYSROOT="$work/absent" sh install.sh preflight)
for part in "icon sets" "Clearlooks" "SVG"; do
    echo "$out" | grep -q "$part" || { echo "FAIL: did not report missing $part"; exit 1; }
done
echo 'Preflight test passed.'
