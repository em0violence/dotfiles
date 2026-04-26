#!/usr/bin/env bash
COLORS="$HOME/.config/hypr/colors.conf"

get_color() {
    grep "^\$${1}" "$COLORS" | awk '{print $3}' | tr -d '#'
}

PRIMARY=$(get_color "primary")
ACCENT=$(get_color "accent")
SURFACE=$(get_color "surface")

hyprctl keyword general:col.active_border "rgb($PRIMARY) rgb($ACCENT) 45deg"
hyprctl keyword general:col.inactive_border "rgb($SURFACE)"
