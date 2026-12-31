set -e
adb install android/app/build/outputs/apk/release/app-release.apk
adb logcat -c
adb shell am start -W -n com.gruffdash.com/.MainActivity
sleep 25
adb logcat -d -b crash
if adb logcat -d -b crash | grep -q "com.gruffdash.com"; then echo "CRASHED"; exit 1; fi
adb shell pidof com.gruffdash.com
echo "STILL RUNNING"
