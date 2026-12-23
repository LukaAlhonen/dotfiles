#!/bin/sh
source "$HOME/.config/sketchybar/colors.sh"

COUNT=$(/bin/zsh -c "brew outdated -q | wc -l | tr -d ' \n'")

COLOR=$GH_MAROON
case "$COUNT" in
  [3-9][0-9]|[1-9][0-9][0-9]*) COLOR=$GH_MAROON ;;
  [1-2][0-9]) COLOR=$GH_BORANGE ;;
  [1-9]) COLOR=$GH_YELLOW ;;
  0) COLOR=$GH_TEAL ;;
esac

sketchybar --set brew label="$COUNT" icon.color="$COLOR" label.color="$CAT_TEXT"
