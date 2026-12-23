#!/bin/sh

POPUP_OFF="sketchybar --set apple.logo popup.drawing=off"
POPUP_CLICK_SCRIPT="sketchybar --set \$NAME popup.drawing=toggle --set \$NAME popup.topmost=on --set \$NAME popup.background.drawing=on --set \$NAME popup.background.color=$GH_BBLACK --set \$NAME popup.background.border_color=$GH_DGRAY --set \$NAME popup.background.border_width=2 --set \$NAME popup.background.corner_radius=5 --set \$NAME popup.y_offset=5"

apple_logo=(
  background.height=25
  icon="􀣺 "
  icon.font.size=17
  icon.color=$GH_FOREGROUND
  icon.y_offset=1
  icon.padding_right=7
  icon.padding_left=7
  padding_right=10
  label.drawing=off
  click_script="$POPUP_CLICK_SCRIPT"
)

apple_prefs=(
  icon="􀍟 "
  icon.color=$GH_BBLUE
  icon.y_offset=1
  label="Preferences"
  click_script="open -a 'System Preferences'; $POPUP_OFF"
)

apple_activity=(
  icon="􀧓 "
  icon.color=$GH_BLUE
  icon.y_offset=1
  label="Activity"
  click_script="open -a 'Activity Monitor'; $POPUP_OFF"
)

apple_lock=(
  icon="􀎡"
  icon.color=$GH_GREEN
  icon.y_offset=1
  label="Lock Screen"
  click_script="pmset displaysleepnow; $POPUP_OFF"
)

apple_shutdown=(
  icon="􀀲 "
  icon.color=$GH_RED
  icon.y_offset=1
  label="Shut Down"
  click_script="osascript -e 'tell app \"System Events\" to shut down'"
)

apple_reboot=(
  icon="􀅉 "
  icon.color=$GH_BYELLOW
  icon.y_offset=1
  label="Reboot"
  click_script="osascript -e 'tell app \"System Events\" to restart'"
)

sketchybar --add item apple.logo left                  \
           --set apple.logo "${apple_logo[@]}"         \
                                                       \
           --add item apple.prefs popup.apple.logo     \
           --set apple.prefs "${apple_prefs[@]}"       \
                                                       \
           --add item apple.activity popup.apple.logo  \
           --set apple.activity "${apple_activity[@]}" \
                                                       \
           --add item apple.lock popup.apple.logo      \
           --set apple.lock "${apple_lock[@]}"         \
                                                       \
           --add item apple.shutdown popup.apple.logo  \
           --set apple.shutdown "${apple_shutdown[@]}" \
                                                       \
           --add item apple.reboot popup.apple.logo    \
           --set apple.reboot "${apple_reboot[@]}"     \
