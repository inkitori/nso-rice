#!/bin/bash
# Highlights the focused AeroSpace workspace's tab in one sketchybar call.
cur=${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}
args=()
for l in zen claude cmux slack discord spotify; do
  [ "$l" = "$cur" ] && c=0xff90f4e4 || c=0xfffff8ff
  args+=(--set "space.$l" background.color=$c)
done
sketchybar "${args[@]}"
