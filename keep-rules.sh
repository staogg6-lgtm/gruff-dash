#!/bin/sh
# Ads pull in an old WorkManager/Room. Without this the release build strips the
# database constructor and the app crashes on launch.
set -e
cat >> android/app/proguard-rules.pro <<'RULES'
-keep class * extends androidx.room.RoomDatabase { <init>(); }
RULES
