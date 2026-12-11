#!/usr/bin/env bash
# Запускать из корня форка hiddify-app: bash apply-malina.sh
set -euo pipefail
test -f pubspec.yaml || { echo "Запустите из корня hiddify-app"; exit 1; }

# 1. Малиновая тема (было 0xFF293CA0)
sed -i 's/0xFF293CA0/0xFFD6124F/g' lib/core/theme/app_theme.dart

# 2. Название в интерфейсе
sed -i 's/static const appName = "Hiddify";/static const appName = "Малина";/' lib/core/model/constants.dart

# 3. Описание файла .exe (то, что видно в свойствах)
sed -i 's/VALUE "FileDescription", "Hiddify"/VALUE "FileDescription", "Malina VPN"/' windows/runner/Runner.rc

echo "Готово. Проверьте: git diff"

# 4. Название приложения на Android (если есть папка android)
if [ -f android/app/src/main/AndroidManifest.xml ]; then
  sed -i 's/android:label="Hiddify"/android:label="Малина"/g' android/app/src/main/AndroidManifest.xml
fi
