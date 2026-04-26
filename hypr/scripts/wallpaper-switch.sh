#!/usr/bin/env bash

WALL_DIR="$HOME/Pictures/Wallpapers/Gruvbox"

SELECTED=$(for img in "$WALL_DIR"/*.{jpg,png,jpeg,JPG,PNG}; do
    [ -f "$img" ] && echo -en "$(basename "$img")\\0icon\\x1f$img\\n"
done | rofi -dmenu \
    -p "  Wallpapers" \
    -theme ~/.config/rofi/wallpaper.rasi \
    -show-icons)

[ -z "$SELECTED" ] && exit 0

WALL="$WALL_DIR/$SELECTED"

# Set wallpaper
awww img "$WALL" \
    --transition-type grow \
    --transition-pos center \
    --transition-duration 1.0 \
    --transition-fps 180 \
    --transition-bezier 0.4,0,0.2,1

# Generate colors
matugen image "$WALL" -m dark --source-color-index 1

# Save last wallpaper
echo "$WALL" > ~/.cache/last_wallpaper

notify-send "Wallpaper updated:)" "$(basename "$WALL")" -i "$WALL" -t 3000
