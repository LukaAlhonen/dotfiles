#!/bin/sh

source "$CONFIG_DIR/colors.sh"

if [ "$SELECTED" = "true" ]; then
  sketchybar --set "$NAME" \
    icon="􀏨" \
    icon.color=$GH_BLUE2
else
  sketchybar --set "$NAME" \
    icon="􀏧" \
    icon.color=$GH_BLUE2
fi
