#!/usr/bin/env zsh

LABEL=$(date '+%a %b %-d %-H:%M:%S')
# 7.2 pt per char (DM Mono 12) + 9 pt padding; fixes width per length so seconds don't jitter
sketchybar --set "$NAME" label="$LABEL" label.width=$(((72 * ${#LABEL} + 95) / 10))
