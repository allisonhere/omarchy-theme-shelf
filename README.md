# Theme Shelf

A copy of the Omarchy 4.6 theme carousel with a **Hide** button under the centered theme preview. Hidden themes stay installed and the picker remembers which ones you hid.

![Theme Shelf showing the White theme with a Hide button beneath it](preview.webp)

## Install

Requires Omarchy 4.6 with its bundled Quickshell and theme commands. Run this from your Omarchy desktop session.

```sh
omarchy plugin add https://github.com/allisonhere/omarchy-theme-shelf.git --enable
```

If you previously installed Theme Shelf by copying it into your plugins directory, remove that copy with `omarchy plugin remove allie.image-picker` before installing from GitHub. Theme Shelf keeps your hidden themes across reinstalls.

Update with `omarchy plugin update allie.image-picker`. If the picker still shows an older layout after updating, restart the shell with `omarchy restart shell`.

## Use

Open the usual **Theme** menu or press **Super+Ctrl+T**.

- Click **Hide** under the centered preview or press **Ctrl+H**.
- Click **Show hidden themes** or press **Ctrl+Shift+H** to open the hidden list. **Unhide** restores a theme to the normal list.

## Restore the built-in picker

Run `omarchy plugin remove allie.image-picker`. To switch back while keeping Theme Shelf installed, run `omarchy plugin disable allie.image-picker`.

Based on Omarchy’s image picker. The preview uses Omarchy’s bundled theme previews and Sunset Lake wallpaper. [Picker source](https://github.com/omacom/omarchy/tree/master/shell/plugins/image-picker) · [Backgrounds](https://github.com/omacom/omarchy-themes-backgrounds) · [License](LICENSE)
