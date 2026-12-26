#!/usr/bin/env bash

SOURCE=$(defaults read ~/Library/Preferences/com.apple.HIToolbox.plist AppleCurrentKeyboardLayoutInputSourceID 2>/dev/null)

# selects the layout directly, since faking its shortcut (hyper - v) puts skhd in resize mode
select_layout() {
    osascript -l JavaScript -e '
        ObjC.import("Carbon")
        function run([id]) {
            const matches = $.TISCreateInputSourceList($({ TISPropertyInputSourceID: id }), false)
            $.TISSelectInputSource(ObjC.castRefToObject(matches).firstObject)
        }' "$1"
}

case "$SENDER" in
"mouse.clicked")
    case ${SOURCE} in
    'com.apple.keylayout.ABC')
        LABEL='TR'
        select_layout 'com.apple.keylayout.Turkish-QWERTY-PC'
        ;;
    'com.apple.keylayout.Turkish-QWERTY-PC')
        LABEL='EN'
        select_layout 'com.apple.keylayout.ABC'
        ;;
    *)
        LABEL=''
        ;;
    esac
    ;;
*)
    case ${SOURCE} in
    'com.apple.keylayout.ABC') LABEL='EN' ;;
    'com.apple.keylayout.Turkish-QWERTY-PC') LABEL='TR' ;;
    *) LABEL='' ;;
    esac
    ;;
esac

sketchybar --set "$NAME" label="$LABEL"
