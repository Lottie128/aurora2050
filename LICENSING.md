# Licensing

Aurora 2050 has two parts with different licences.

## GPL-3.0-or-later: `themes/`

`themes/Aurora2050-Dark` and `themes/Aurora2050-Light` (the GTK 2, GTK 3 and Openbox themes) are adapted from the SliTaz-Dark and SliTaz-Light themes in the SliTaz project's `slitaz-configs`, version 398 ([source archive](https://hg.slitaz.org/slitaz-configs/archive/398.tar.bz2), files `rootfs/usr/share/themes/SliTaz-Dark` and `SliTaz-Light`).

- **Upstream:** Copyright (c) 2007-2013 SliTaz GNU/Linux. Released under the GNU General Public License version 3, or (at your option) any later version. That notice is kept, unchanged, in [themes/SLITAZ-COPYING](themes/SLITAZ-COPYING).
- **Aurora's changes** to these themes are released under the same terms: GNU General Public License version 3, or (at your option) any later version. The full text of version 3 is in [LICENSE](LICENSE).

You may use, change and share them under the GPL. If you share a changed version, it must stay under the GPL, and its source must be available.

## MIT: everything else

Everything outside `themes/` was written for Aurora 2050 and is released under the [MIT licence](LICENSE-MIT). That covers:

- the SVG icons in `icons/`
- `install.sh`, `aurora`, `glass/full`, `glass/lean` and `tests/`
- `cocon.css`
- the README, the docs and the screenshots
- the *Refraction* wallpaper (`Refraction.jpg`)

You can reuse these in any project, including closed-source ones, as long as you keep the copyright notice.

## Why not all MIT?

Code that is derived from GPL work cannot be relicensed as MIT. Keeping the two parts separate lets the original work be as open as possible while respecting the SliTaz authors' licence.
