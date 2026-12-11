#!/usr/bin/env bash
set -euo pipefail
test -f pubspec.yaml || { echo "Запустите из корня hiddify-app"; exit 1; }

# 1. Всегда малиновая тема (раньше Windows подставлял свой синий акцент)
sed -i 's/lightColorScheme ?? ColorScheme.fromSeed/ColorScheme.fromSeed/' lib/core/theme/app_theme.dart
sed -i 's/darkColorScheme ?? ColorScheme.fromSeed/ColorScheme.fromSeed/' lib/core/theme/app_theme.dart
sed -i 's/0xFF293CA0/0xFFD6124F/g' lib/core/theme/app_theme.dart
# 2. Цвет большой кнопки и логотипа
sed -i 's/0xFF4a4d8b/0xFFD6124F/g' lib/core/theme/theme_extensions.dart
sed -i 's/#455FE9/#D6124F/g' assets/images/logo.svg
# 3. Название во всех языках
sed -i 's/"appTitle": "Hiddify"/"appTitle": "Малина"/' assets/translations/*.i18n.json
sed -i 's/static const appName = "Hiddify";/static const appName = "Малина";/' lib/core/model/constants.dart
# 4. Название окна Windows (везде одинаково, чтобы не сломать запуск)
sed -i 's/L"Hiddify"/L"Malina"/g; s/FindWindowA(NULL, "Hiddify")/FindWindowA(NULL, "Malina")/' windows/runner/main.cpp
sed -i 's/VALUE "FileDescription", "Hiddify"/VALUE "FileDescription", "Malina VPN"/' windows/runner/Runner.rc
# 5. Название на Android
if [ -f android/app/src/main/AndroidManifest.xml ]; then
  sed -i 's/android:label="Hiddify"/android:label="Малина"/g' android/app/src/main/AndroidManifest.xml
fi
