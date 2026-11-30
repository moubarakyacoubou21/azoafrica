#!/bin/bash
# Smoke test inside the Android emulator: install the signed app that the site offers
# for download, open it, open a profile sheet, check the back key, restart offline.
set -x
mkdir -p out
APK=app/azo.apk; [ -f "$APK" ] || APK=android/app/build/outputs/apk/debug/app-debug.apk
echo "$APK" > out/apk-used.txt
sleep 45                                   # let the emulator's own launcher settle
adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS
adb install -r "$APK" > out/install.txt 2>&1
adb logcat -c
adb shell am start -W -n com.azoafrica.app/.MainActivity > out/start.txt 2>&1
sleep 30
adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS
sleep 2
adb exec-out screencap -p > out/shot-1-home.png
adb shell input tap 207 1845               # first category tile -> results
sleep 5
adb exec-out screencap -p > out/shot-2-results.png
adb shell input tap 827 1462               # "View profile" button -> sheet
sleep 4
adb exec-out screencap -p > out/shot-3-sheet.png
adb shell input keyevent KEYCODE_BACK      # should close the sheet only
sleep 3
adb exec-out screencap -p > out/shot-4-back1.png
adb shell dumpsys activity activities | grep -E "topResumedActivity" > out/after-back1.txt
adb shell input keyevent KEYCODE_BACK      # should leave the app
sleep 3
adb shell dumpsys activity activities | grep -E "topResumedActivity" > out/after-back2.txt
adb shell am force-stop com.azoafrica.app
adb shell svc wifi disable
adb shell svc data disable
sleep 5
adb shell am start -W -n com.azoafrica.app/.MainActivity >> out/start.txt 2>&1
sleep 15
adb exec-out screencap -p > out/shot-5-offline.png
adb shell svc wifi enable
adb shell svc data enable
adb logcat -d -v brief AndroidRuntime:E chromium:E '*:S' > out/logcat.txt
adb shell getprop ro.build.version.release > out/android-version.txt
exit 0
