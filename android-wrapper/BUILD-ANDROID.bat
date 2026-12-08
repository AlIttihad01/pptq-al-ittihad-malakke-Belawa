@echo off
setlocal
cd /d "%~dp0"

set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot"
set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
set "ANDROID_SDK_ROOT=%ANDROID_HOME%"
set "PATH=%JAVA_HOME%\bin;%ANDROID_HOME%\platform-tools;%PATH%"

echo ==========================================
echo BANK MINI MSA - Siapkan dan Build Android
echo ==========================================
echo.

if not exist "%JAVA_HOME%\bin\java.exe" (
  echo [GAGAL] JDK 17 tidak ditemukan: %JAVA_HOME%
  pause
  exit /b 1
)
if not exist "%ANDROID_HOME%\cmdline-tools" (
  echo [GAGAL] Android SDK Command-line Tools belum terpasang.
  echo Pasang melalui Android Studio ^> SDK Manager ^> SDK Tools.
  pause
  exit /b 2
)
if not exist "%~dp0bank-mini-msa-release.keystore" (
  echo [GAGAL] Signing key belum ada di folder ini.
  echo Salin bank-mini-msa-release.keystore ke folder android-wrapper.
  pause
  exit /b 3
)

call bubblewrap updateConfig --jdkPath "%JAVA_HOME%"
if errorlevel 1 goto failed
call bubblewrap updateConfig --androidSdkPath "%ANDROID_HOME%"
if errorlevel 1 goto failed

echo.
echo Membuat proyek Android dari twa-manifest.json...
call bubblewrap update --manifest="%~dp0twa-manifest.json" --skipVersionUpgrade
if errorlevel 1 goto failed

echo.
echo Membuat APK dan AAB bertanda tangan...
echo Bubblewrap akan meminta password signing key bila belum tersedia.
call bubblewrap build --manifest="%~dp0twa-manifest.json" --signingKeyPath="%~dp0bank-mini-msa-release.keystore" --signingKeyAlias="bank-mini-msa"
if errorlevel 1 goto failed

echo.
echo [BERHASIL] Periksa file app-release-bundle.aab di folder ini.
pause
exit /b 0

:failed
echo.
echo [GAGAL] Build belum selesai. Simpan pesan error untuk pemeriksaan.
pause
exit /b 1
