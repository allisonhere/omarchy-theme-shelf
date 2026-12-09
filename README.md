# Theme Shelf

A copy of the Omarchy 4.6 theme carousel with a **Hide** button under each theme preview. Hidden themes stay installed and the picker remembers which ones you hid.

## Install

Install from an Omarchy 4.6 desktop session.

```sh
omarchy plugin add https://github.com/allisonhere/omarchy-theme-shelf.git --enable
```

If you already have a local checkout, you can also run `./install.sh`. To switch an existing manual install to Git-based updates, run `./uninstall.sh` before `omarchy plugin add`. Theme Shelf keeps your hidden themes across reinstalls.

## Use

Open the usual **Theme** menu or press **Super+Ctrl+T**.

- Click **Hide** under a preview or press **Ctrl+H** on the selected theme.
- Click **Show hidden themes** or press **Ctrl+Shift+H** to open the hidden list. **Unhide** restores a theme to the normal list.

## Restore the built-in picker

Run `omarchy plugin remove allie.image-picker` or `./uninstall.sh`. To switch back while keeping Theme Shelf installed, run `omarchy plugin disable allie.image-picker`.

Based on Omarchy’s image picker. [Source](https://github.com/omacom/omarchy/tree/master/shell/plugins/image-picker) · [License](LICENSE)
