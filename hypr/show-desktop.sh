#!/usr/bin/env bash

TMP_FILE="$XDG_RUNTIME_DIR/hyprland-show-desktop"
CURRENT_WORKSPACE=$(hyprctl -j activeworkspace | jq -r '.name')

if [ -s "$TMP_FILE-$CURRENT_WORKSPACE" ]; then
  mapfile -t ADDRESS_ARRAY < "$TMP_FILE-$CURRENT_WORKSPACE"
  CMDS=""
  for address in "${ADDRESS_ARRAY[@]}"; do
    CMDS+="dispatch movetoworkspacesilent name:$CURRENT_WORKSPACE,address:$address;"
  done
  hyprctl --batch "$CMDS"
  rm -f "$TMP_FILE-$CURRENT_WORKSPACE"
else
  mapfile -t ADDRESS_ARRAY < <(
    hyprctl -j clients | jq -r --arg CW "$CURRENT_WORKSPACE" '.[] | select(.workspace.name == $CW) | .address'
  )

  CMDS=""
  for address in "${ADDRESS_ARRAY[@]}"; do
    CMDS+="dispatch movetoworkspacesilent special:desktop,address:$address;"
  done

  hyprctl --batch "$CMDS"
  printf '%s\n' "${ADDRESS_ARRAY[@]}" > "$TMP_FILE-$CURRENT_WORKSPACE"
fi
