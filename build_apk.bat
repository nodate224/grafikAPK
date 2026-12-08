@echo off
chcp 65001 >nul
echo ============================================
echo   Мой график - сборка Android APK (v2)
echo ============================================
echo.
echo [1/4] Проверка Node.js...
where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo ОШИБКА: Node.js не найден.
  echo Скачайте и установите: https://nodejs.org ^(кнопка LTS^)
  echo После установки закройте это окно и запустите заново.
  pause
  exit /b 1
)
node -v
echo.

echo [2/4] Проверка Android SDK...
if "%ANDROID_HOME%"=="" if "%ANDROID_SDK_ROOT%"=="" (
  echo.
  echo ОШИБКА: Android SDK не найден ^(ANDROID_HOME не задан^).
  echo.
  echo Что делать — два варианта:
  echo.
  echo ВАРИАНТ А ^| Простой: собрать APK в облаке через GitHub
  echo   Загрузите папку проекта на github.com и запустите
  echo   готовый workflow .github/workflows/build-apk.yml
  echo   APK скачается из раздела Actions -^> Artifacts.
  echo.
  echo ВАРИАНТ Б ^| Локально:
  echo   1. Установите Android Studio: https://developer.android.com/studio
  echo   2. Запустите Android Studio и доставьте SDK ^(|SDK Manager|^)
  echo   3. Задайте переменную ^(в PowerShell^):
  echo      setx ANDROID_HOME "%LOCALAPPDATA%\Android\Sdk"
  echo   4. Перезапустите этот скрипт.
  echo.
  pause
  exit /b 1
)
echo Android SDK найден: %ANDROID_HOME%%ANDROID_SDK_ROOT%
echo.

echo [3/4] Платформа Android и сборка...
where cordova >nul 2>nul
if errorlevel 1 call npm install -g cordova
if not exist platforms\android call cordova platform add android
call cordova build android
if errorlevel 1 (
  echo.
  echo ОШИБКА СБОРКИ: см. сообщения выше.
  pause
  exit /b 1
)
echo.

echo [4/4] Проверка результата...
if exist platforms\android\app\build\outputs\apk\debug\app-debug.apk (
  echo ============================================
  echo   УСПЕХ! APK готов:
  echo   %CD%\platforms\android\app\build\outputs\apk\debug\app-debug.apk
  echo ============================================
) else (
  echo ОШИБКА: файл APK не найден после сборки.
)
pause
