#!/bin/bash
# Сборка APK «Маленького инженера» из этой папки.
# Нужно: Unity 6000.0.84f1 с модулем Android Build Support (OpenJDK + Android SDK & NDK).
# Путь к Unity можно задать: UNITY=/путь/к/Editor/Unity ./build_apk.sh
set -e
cd "$(dirname "$0")"
UNITY=${UNITY:-$HOME/Unity/Hub/Editor/6000.0.84f1/Editor/Unity}
mkdir -p Builds
"$UNITY" -batchmode -nographics -projectPath "$PWD" -buildTarget Android \
  -executeMethod BuildScript.BuildAndroid -quit -logFile "$PWD/Builds/build.log"
grep -q "Build Finished, Result: Success" Builds/build.log && echo "Готово: Builds/LittleEngineer.apk" || { echo "Ошибка сборки, см. Builds/build.log"; exit 1; }
