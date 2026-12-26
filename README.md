# Aurora 2050

A light and dark theme for **SliTaz Cocon**. Aurora pairs blue glass folders and rounded window controls with the *Refraction* wallpaper. The folders stay blue when you switch modes from Cocon's control panel.

![Midnight desktop with the Files window, blue folders and glass dock](docs/dark.png)

| Frost · light desktop | Midnight · app launcher |
| --- | --- |
| [![Light desktop](docs/light.png)](docs/light.png) | [![Dark launcher](docs/dark-launcher.png)](docs/dark-launcher.png) |

[View the light launcher](docs/light-launcher.png) · [Open the wallpaper](Refraction.jpg)

## Install

**Aurora 2050 is for SliTaz with the Cocon desktop.** On Xubuntu or another XFCE desktop, use [ZeroAI Glass](https://github.com/Lottie128/zeroai-glass) instead. It has the same Mac-style idea and the same wallpaper, and it was made for XFCE.

You need:

- SliTaz with the Cocon desktop (Openbox and GTK 3.22, the default on SliTaz rolling)
- the parts a standard Cocon install already has: the SliTaz-Dark and SliTaz-Light icon sets, the GTK 2 Clearlooks engine and SVG image support. The installer checks for them and tells you if any are missing.
- a normal user account, not root

### Step by step

1. Open a terminal: click the terminal icon in the dock, or choose **Terminal** from the launcher.
2. Download Aurora and go into its folder. Copy these lines, paste them into the terminal and press **Enter**:

   ```sh
   cd ~
   wget -O aurora2050.tar.gz https://github.com/Lottie128/aurora2050/archive/refs/heads/main.tar.gz
   tar -xzf aurora2050.tar.gz
   cd aurora2050-main
   ```

   If you have `git`, you can use `git clone https://github.com/Lottie128/aurora2050.git && cd aurora2050` instead.

3. Install it and switch to the dark look:

   ```sh
   sh install.sh
   ~/.local/bin/aurora dark
   ```

4. For the light look, run `~/.local/bin/aurora light`. Run either command again at any time to switch.

If an app keeps its old colours, sign out and back in.

If the installer says **"Already exists"**, nothing has been changed. What to do depends on the path it names:

- **It names `~/.local/share/aurora2050-theme`, or a path that contains `Aurora2050`:** Aurora is already installed from an earlier download. To replace it, run these from the folder you're in now:

  ```sh
  ~/.local/bin/aurora restore    # skip this line if you never ran "aurora dark" or "aurora light"
  sh install.sh uninstall
  sh install.sh
  ```

  If `aurora restore` says "No original settings to restore", go straight to the second line.
- **It names any other path** (for example a theme with the same name from somewhere else): that file is not Aurora's. Aurora won't touch it. Rename or move it yourself if you no longer need it, then run `sh install.sh` again.

If the installer prints **"Note: these parts of a standard SliTaz Cocon desktop were not found"**, Aurora is installed, but some icons or older apps will look plain until you add the parts it lists. A full SliTaz Cocon install already has them: the SliTaz-Dark and SliTaz-Light icon sets, the GTK 2 Clearlooks engine and SVG image support.

### Details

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

## Credits and licence

Aurora 2050 uses two licences, because part of it is adapted from SliTaz:

| Part | Licence |
| --- | --- |
| `themes/` (GTK and Openbox themes adapted from SliTaz-Light and SliTaz-Dark in [`slitaz-configs` version 398](https://hg.slitaz.org/slitaz-configs/archive/398.tar.bz2), © 2007-2013 SliTaz GNU/Linux) | [GPL-3.0-or-later](LICENSE), the same terms as the SliTaz original ([its notice](themes/SLITAZ-COPYING)) |
| Everything else: the icons in `icons/`, `install.sh`, `aurora`, `glass/`, `cocon.css`, `tests/`, the docs and the *Refraction* wallpaper | [MIT](LICENSE-MIT) |

[LICENSING.md](LICENSING.md) has the details. Aurora changes the palettes, window controls, spacing and desktop styling of the SliTaz themes. The icons inherit missing entries from the installed SliTaz, Adwaita and hicolor themes. The [wallpaper prompt](docs/wallpaper-prompt.txt) documents how the AI-generated *Refraction* background was created.

The screenshots show Cocon running on an isolated X11 desktop with Compton's lean profile.
