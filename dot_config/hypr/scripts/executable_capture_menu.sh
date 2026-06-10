#!/bin/bash

OPTIONS="📷 Screenshot Full\n📷 Screenshot Region\n🎥 Record Full\n🎥 Record Region\n🛑 Stop Recording"
CHOICE=$(echo -e "$OPTIONS" | rofi -dmenu -p "Capture Menu" -theme-str 'window {width: 300px;}')

case $CHOICE in
*Screenshot\ Full) ~/.config/hypr/scripts/screenshot.sh full ;;
*Screenshot\ Region) ~/.config/hypr/scripts/screenshot.sh ;;
*Record\ Full) ~/.config/hypr/scripts/screenrecord.sh ;;
*Record\ Region) ~/.config/hypr/scripts/screenrecord.sh region ;;
*Stop\ Recording) ~/.config/hypr/scripts/screenrecord.sh ;;
esac
