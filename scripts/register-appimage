#!/usr/bin/env bash
set -euo pipefail

APPIMAGE_PATH="${APPIMAGE_PATH:-}"
APP_NAME="${APP_NAME:-}"
OUT_PREFIX="${OUT_PREFIX:-$HOME/.local}"

if [ -z "$APPIMAGE_PATH" ]; then
  printf 'Error: APPIMAGE_PATH not set\n' >&2
  exit 1
fi

if [ ! -f "$APPIMAGE_PATH" ] || [ ! -r "$APPIMAGE_PATH" ]; then
  printf 'Error: AppImage file not found or is not readable: %s\n' "$APPIMAGE_PATH" >&2
  exit 1
fi

APPIMAGE_PATH="$(realpath -- "$APPIMAGE_PATH")"

if [ -z "$APP_NAME" ]; then
  printf 'Warn: APP_NAME not set. Will try to auto-detect\n' >&2
fi

OUTPUT_DIR="${OUT_PREFIX}/share/applications"
ICONS_OUT_DIR="${OUT_PREFIX}/share/icons"
MIME_OUT_DIR="${OUT_PREFIX}/share/mime"

tmp_dir="$(mktemp -d -- '/tmp/appimage.XXXXXX')"
trap 'rm -rf -- "$tmp_dir"' INT EXIT

(
  cd -- "$tmp_dir"
  "$APPIMAGE_PATH" --appimage-extract >/dev/null
)

squashfs_root="${tmp_dir}/squashfs-root"

# Copy icons
if [ -d "${squashfs_root}/usr/share/icons" ]; then
  printf 'Debug: found /usr/share/icons (directory). Copying to %s\n' "$ICONS_OUT_DIR" >&2
  mkdir -p -- "$ICONS_OUT_DIR"
  cp -rf -- "${squashfs_root}/usr/share/icons/." "${ICONS_OUT_DIR}/"
fi

# Copy mime info
if [ -d "${squashfs_root}/usr/share/mime" ]; then
  printf 'Debug: found /usr/share/mime (directory). Copying to %s\n' "$MIME_OUT_DIR" >&2
  mkdir -p -- "$MIME_OUT_DIR"
  cp -rf -- "${squashfs_root}/usr/share/mime/." "${MIME_OUT_DIR}/"
fi

# Copy first matching .desktop file and point Exec= at the AppImage
desktop_src=""
for desktopfile in "${squashfs_root}"/*.desktop; do
  if [ -f "$desktopfile" ]; then
    desktop_src="$desktopfile"
    break
  fi
done

# Copy .desktop file
if [ -n "$desktop_src" ]; then
  new_output_file="${OUTPUT_DIR}/$(basename -- "$desktop_src")"
  printf 'Debug: found .desktop (%s). Writing to %s\n' "$desktop_src" "$new_output_file" >&2

  mkdir -p --  "$OUTPUT_DIR"
  # Escape & and delimiter | for safe sed replacement
  escaped_path="$(printf '%s' "$APPIMAGE_PATH" | sed -e 's/[&|]/\\&/g')"
  sed -e "s|^Exec=.*|Exec=\"${escaped_path}\" %U|" \
      "$desktop_src" > "$new_output_file"
else
  if [ -z "$APP_NAME" ]; then
    printf 'Error: unable to detect app name and APP_NAME not set\n' >&2
    exit 1
  fi

  fallback_file="${OUTPUT_DIR}/${APP_NAME}.desktop"
  printf 'Warning: no .desktop file found in %s. Writing fallback to %s\n' "$squashfs_root" "$fallback_file" >&2

  cat > "$fallback_file" <<EOF
[Desktop Entry]
Type=Application
Name=${APP_NAME}
Exec="${APPIMAGE_PATH}" %U
Icon=application-x-executable
Terminal=false
Categories=Utility;
StartupNotify=true
EOF
fi
