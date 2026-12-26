#!/usr/bin/env zsh

case $INFO in
"Activity Monitor") ICON=󰄪 ;;
"Arc") ICON=󰞍 ;;
"Bitwarden") ICON=󰞀 ;;
"Calculator") ICON=󰃬 ;;
"Calendar") ICON= ;;
"Code") ICON=󰨞 ;;
"Dictionary") ICON=󰘝 ;;
"Discord") ICON= ;;
"FaceTime") ICON= ;;
"Finder") ICON=󰀶 ;;
"Firefox") ICON=󰈹 ;;
"Ghostty") ICON=󰊠 ;;
"Google Chrome") ICON= ;;
"Hyper") ICON=󰆍 ;;
"IINA") ICON=󰕼 ;;
"kitty") ICON=󰄛 ;;
"Messages") ICON= ;;
"Music") ICON= ;;
"Notion") ICON=󰎚 ;;
"Obsidian") ICON= ;;
"OrbStack") ICON=󰡨 ;;
"Podcasts") ICON=󰦔 ;;
"Preview") ICON= ;;
"Prism Launcher") ICON=󰍳 ;;
"PS Remote Play") ICON= ;;
"Signal") ICON=󰭹 ;;
"Spotify") ICON= ;;
"Steam") ICON= ;;
"System Information") ICON=󰘚 ;;
"System Settings") ICON=󰒓 ;;
"TextEdit") ICON= ;;
"Transmission") ICON=󰶘 ;;
"Vivaldi") ICON=󰰫 ;;
"Zed") ICON=󰬡 ;;
*) ICON= ;;
esac

sketchybar --set "$NAME" icon="$ICON" --set "$NAME.name" label="$INFO"
