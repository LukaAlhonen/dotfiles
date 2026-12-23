#!/bin/sh

weather=(
    # icon=􀇔
    icon="􀇕"
    icon.color=$GH_BYELLOW
    label.color=$GH_FOREGROUND
    label.padding_right=7
    icon.padding_left=7

    label.y_offset=1
    icon.y_offset=1
    background.drawing=on
    background.border_width=2
    background.color=$GH_BBLACK
    background.border_color=$GH_DGRAY
    background.corner_radius=5
    background.height=25
    update_freq=1800
    script="$PLUGIN_DIR/weather.sh"
)

sketchybar --add item weather q \
    --set weather "${weather[@]}"\
    --subscribe weather system_woke
