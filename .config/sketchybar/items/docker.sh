#! /bin/sh

docker=(
  icon="􀐟"
  icon.color=$GH_BLUE
  label.color=$GH_FOREGROUND
  label="x"
  label.padding_right=7
  icon.padding_left=7
  icon.padding_right=7
  label.y_offset=1
  icon.y_offset=1
)

sketchybar --add item docker right \
           --set docker "${docker[@]}"
