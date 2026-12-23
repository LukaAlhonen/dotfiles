#!/bin/sh

# Some events send additional information specific to the event in the $INFO
# variable. E.g. the front_app_switched event sends the name of the newly
# focused application in the $INFO variable:
# https://felixkratz.github.io/SketchyBar/config/events#events-and-scripting

if [ "$SENDER" = "front_app_switched" ]; then
  source "$HOME/.config/sketchybar/colors.sh"
  ICON="􀆪"
  COLOR=$CAT_PEACH
  LABEL=$INFO
  case "$INFO" in
    "WezTerm")
      ICON="􁹜 " COLOR=$GH_BLUE
      ;;
    "Steam Helper")
      ICON="􀛹 " COLOR=$GH_BLUE LABEL="Steam"
      ;;
    "Steam")
      ICON="􀛹 " COLOR=$GH_BLUE LABEL="Steam"
      ;;
    "Balatro")
      ICON="􀊵 " COLOR=$GH_RED
      ;;
    "Zed")
      ICON="􀋨 " COLOR=$GH_YELLOW
      ;;
    "Docker Desktop")
      ICON="􀐟 " COLOR=$GH_BLUE
      ;;
    "Safari")
      ICON="􀎭 " COLOR=$GH_BBLUE
      ;;
    "Spotify")
      ICON="􂙩 " COLOR=$CAT_GREEN
      ;;
    "Xcode")
      ICON="􀙅 " COLOR=$GH_BBLUE
      ;;
    "Finder")
      ICON="􀥯 " COLOR=$GH_BBLUE
      ;;
    "System Settings")
      ICON="􀍟 " COLOR=$GH_BBLUE
      ;;
    "ChatGPT")
      ICON="􀣳" COLOR=$GH_TEAL
      ;;
    "Notes")
      ICON="􀓕" COLOR=$GH_BBLUE
      ;;
    "Pages")
      ICON="􁚛" COLOR=$GH_BBLUE
      ;;
    "IntelliJ IDEA")
      ICON="􂊭" COLOR=$GH_BLUE
      ;;
    "Mail")
      ICON="􀍖" COLOR=$GH_BBLUE
      ;;
    "Zen")
      ICON="􀨁" COLOR=$CAT_ORANGE
      ;;
    "Obsidian")
      ICON="􁞓 " COLOR=$GH_MAGENTA
      ;;
    "Ghostty")
      ICON="􁊕 " COLOR=$GH_BLUE
      ;;
    *)
      ICON="􃎺 " COLOR=$GH_MAROON
      ;;
  esac
  sketchybar --set "$NAME" label="$LABEL" icon="$ICON" icon.color=$COLOR
fi
