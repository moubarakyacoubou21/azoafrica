#!/bin/bash
# Smoke test run inside the Android emulator: install, open, scroll, back key, offline restart.
set -x
mkdir -p out
adb install -r android/app/build/outputs/apk/debug/app-debug.apk > out/install.txt 2>&1
adb logcat -c
adb shell am start -W -n com.azoafrica.app/.MainActivity > out/start.txt 2>&1
sleep 35
adb exec-out screencap -p > out/shot-1-home.png
adb shell input swipe 540 1900 540 700 500
sleep 4
adb exec-out screencap -p > out/shot-2-scroll.png
adb shell input keyevent KEYCODE_BACK
sleep 4
adb shell dumpsys activity activities | grep -E "ResumedActivity" > out/after-back.txt
adb shell am force-stop com.azoafrica.app
adb shell svc wifi disable
adb shell svc data disable
sleep 5
adb shell am start -W -n com.azoafrica.app/.MainActivity >> out/start.txt 2>&1
sleep 15
adb exec-out screencap -p > out/shot-3-offline.png
adb shell svc wifi enable
adb shell svc data enable
adb logcat -d -v brief AndroidRuntime:E chromium:W ActivityManager:I '*:S' > out/logcat.txt
adb shell getprop ro.build.version.release > out/android-version.txt
exit 0
