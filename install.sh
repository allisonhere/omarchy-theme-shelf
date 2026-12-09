#!/usr/bin/env bash
set -euo pipefail

project_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
plugin_id=allie.image-picker
plugins_dir="$HOME/.config/omarchy/plugins"
destination="$plugins_dir/$plugin_id"

omarchy plugin validate "$project_dir"
omarchy-shell shell rescanPlugins >/dev/null

mkdir -p -- "$plugins_dir"
staging=$(mktemp -d "$plugins_dir/.theme-shelf.XXXXXX")
trap 'rm -rf -- "$staging"' EXIT
cp -R -- "$project_dir"/{ImagePicker.qml,ImagePickerModel.js,PreviewHold.qml,manifest.json,LICENSE,i18n} "$staging/"

if [[ ! -e $destination && ! -L $destination ]]; then
  mv -T -- "$staging" "$destination"
elif ! diff -qr -- "$staging" "$destination" >/dev/null; then
  manifest="$destination/manifest.json"
  if [[ -L $destination || -L $manifest || ! -f $manifest ]] ||
    ! jq -e --slurpfile updated "$staging/manifest.json" '
      .name == "Theme picker with Hide" and
      (.name = $updated[0].name) == $updated[0]
    ' "$manifest" >/dev/null; then
    echo "A different copy already exists at $destination." >&2
    exit 1
  fi

  mv -T -- "$staging/manifest.json" "$manifest"
fi

omarchy-shell shell rescanPlugins >/dev/null
for ((attempt = 0; attempt < 40; attempt++)); do
  if omarchy plugin list --json | jq -e --arg id "$plugin_id" 'any(.[]; .id == $id)' >/dev/null; then
    omarchy plugin enable "$plugin_id"
    exit 0
  fi
  sleep 0.05
done

echo "Copied the picker to $destination. The running shell did not discover it." >&2
exit 1
