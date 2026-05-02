#!/usr/bin/env bash

# Change this if needed
DEVICE="192.168.0.27:5555"

# Connect if not already connected
if ! adb devices | awk -v d="$DEVICE" '$1==d && $2=="device"{found=1} END{exit !found}'; then
  adb connect "$DEVICE" >/dev/null 2>&1
  adb -s "$DEVICE" wait-for-device
fi

case "$1" in
  up)        adb -s "$DEVICE" shell input keyevent 19 ;;
  down)      adb -s "$DEVICE" shell input keyevent 20 ;;
  left)      adb -s "$DEVICE" shell input keyevent 21 ;;
  right)     adb -s "$DEVICE" shell input keyevent 22 ;;
  ok|enter)  adb -s "$DEVICE" shell input keyevent 23 ;;
  
  back)      adb -s "$DEVICE" shell input keyevent 4 ;;
  home)      adb -s "$DEVICE" shell input keyevent 3 ;;
  menu)      adb -s "$DEVICE" shell input keyevent 82 ;;
  recent)    adb -s "$DEVICE" shell input keyevent 187 ;;
  
  play)      adb -s "$DEVICE" shell input keyevent 126 ;;
  pause)     adb -s "$DEVICE" shell input keyevent 127 ;;
  toggle)    adb -s "$DEVICE" shell input keyevent 85 ;;
  next)      adb -s "$DEVICE" shell input keyevent 87 ;;
  prev)      adb -s "$DEVICE" shell input keyevent 88 ;;
  
  volup)     adb -s "$DEVICE" shell input keyevent 24 ;;
  voldown)   adb -s "$DEVICE" shell input keyevent 25 ;;
  mute)      adb -s "$DEVICE" shell input keyevent 164 ;;
  
  power)     adb -s "$DEVICE" shell input keyevent 26 ;;
  
  search)    adb -s "$DEVICE" shell input keyevent 84 ;;
  
  type)
  	shift
  	TEXT="$*"
  	TEXT="${TEXT// /%s}"   # convert spaces to Android-safe spaces
  	adb -s "$DEVICE" shell input text "$TEXT"
  	;;

  # SmartTube launch shortcut
  smarttube) adb -s "$DEVICE" shell monkey -p com.liskovsoft.smarttubetv.beta -c android.intent.category.LAUNCHER 1 ;;
  
  # More reliable media control fallback
  pp)        adb -s "$DEVICE" shell cmd media_session dispatch play-pause ;;
  
  *)
    echo "Usage: tv {up|down|left|right|ok|back|home|menu|recent|play|pause|toggle|next|prev|volup|voldown|mute|power|search|smarttube|pp}"
    exit 1
    ;;
esac
