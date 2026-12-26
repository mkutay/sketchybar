#!/usr/bin/env sh

sketchybar --set "$NAME" label="$("${0%/*}/smc_temp" || echo "?")°C"
