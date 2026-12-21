# Aurora 2050

A light and dark theme for **SliTaz Cocon**. Aurora pairs blue glass folders and rounded window controls with the *Refraction* wallpaper. The folders stay blue when you switch modes from Cocon's control panel.

![Midnight desktop with the Files window, blue folders and glass dock](docs/dark.png)

| Frost · light desktop | Midnight · app launcher |
| --- | --- |
| [![Light desktop](docs/light.png)](docs/light.png) | [![Dark launcher](docs/dark-launcher.png)](docs/dark-launcher.png) |

[View the light launcher](docs/light-launcher.png) · [Open the wallpaper](Refraction.jpg)

## Install

Use a regular user account in a SliTaz Cocon session with Openbox, GTK 3.22, SVG icon support and the SliTaz light and dark icon sets. GTK 2 applications need the Clearlooks engine.

Download the source archive and extract it, or clone this repository. Open a terminal in the project directory and run these commands.

```sh
sh install.sh
~/.local/bin/aurora dark
```

Select the other palette with `~/.local/bin/aurora light`. Sign out and back in if an application keeps its old colors.

* **Full theme** — The two commands select the GTK, Openbox and icon themes. They also set the wallpaper for both modes if Cocon Files already had a configuration on first use. Otherwise, select `~/.local/share/aurora2050-theme/Refraction.jpg` in Desktop Preferences.
* **Cocon's own switch** — Cocon selects its system palettes and app icons. Aurora supplies the folder and Desktop icons in both system icon themes through links in `~/.icons`. The round controls stay in place through a user GTK stylesheet.
* **Optional blur** — With Compton 0.1_beta2 installed and no other compositor running, use `~/.local/share/aurora2050-theme/glass/lean` in a terminal for the effect shown here. Press Ctrl+C to stop. The `full` profile also blurs Files and terminals. Neither starts automatically.

The installer checks for conflicts before creating links. If a theme, icon override or command already exists at a target path, the installer stops. It makes no changes under `/usr` and bundles no compositor executable.

## Restore or remove

Run these commands from the project directory. Skip the first if you never applied a palette.

```sh
~/.local/bin/aurora restore
sh install.sh uninstall
```

The first palette selection saves your original GTK, Openbox and applicable Cocon Files settings in `~/.local/state/aurora2050/original`. Restore saves the current versions under `before-restore.*` in the same parent directory and reinstates the originals. Uninstall removes the links it created and moves the installed copy to `~/.local/share/aurora2050-removed.*`. Sign out and back in to refresh cached icons.

## Customize

![Twelve Aurora application icons](docs/preview.svg)

Edit the GTK styles and Openbox controls in [themes](themes), the scalable artwork in [icons](icons), and Cocon's panel, dock and launcher in [cocon.css](cocon.css). The installer copies these files into `~/.local/share/aurora2050-theme`. Editing the checkout alone won't change an installed copy.

## Credits and license

Aurora 2050 is distributed under the [GNU General Public License v3.0](LICENSE) (GPL-3.0-only).

The GTK and Openbox themes adapt the SliTaz project's SliTaz-Light and SliTaz-Dark themes from `slitaz-configs` version 398. Aurora changes the palettes, window controls, spacing and desktop styling. The icons inherit missing entries from installed SliTaz, Adwaita and hicolor themes. The [wallpaper prompt](docs/wallpaper-prompt.txt) documents how the AI-generated *Refraction* background was created.

The screenshots show Cocon running on an isolated X11 desktop with Compton's lean profile.
