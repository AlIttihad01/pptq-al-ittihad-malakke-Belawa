@echo off
setlocal

set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot"
set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
set "ANDROID_SDK_ROOT=%ANDROID_HOME%"
set "PATH=%JAVA_HOME%\bin;%ANDROID_HOME%\platform-tools;%PATH%"

echo ==========================================
echo BANK MINI MSA - Pemeriksaan Android
echo ==========================================
echo.

if not exist "%JAVA_HOME%\bin\java.exe" (
  echo [GAGAL] JDK 17 tidak ditemukan:
  echo %JAVA_HOME%
  echo.
  echo Pastikan Temurin JDK 17 sudah terpasang.
  pause
  exit /b 1
)

if not exist "%ANDROID_HOME%\cmdline-tools" (
  echo [BELUM SIAP] Android SDK Command-line Tools belum ditemukan.
  echo.
  echo Buka Android Studio ^> More Actions ^> SDK Manager
  echo Pilih tab SDK Tools, centang Android SDK Command-line Tools (latest),
  echo lalu klik Apply dan tunggu sampai selesai.
  echo.
  echo Setelah selesai, jalankan file ini kembali.
  pause
  exit /b 2
)

echo [OK] JDK 17 ditemukan.
echo [OK] Android SDK Command-line Tools ditemukan.
echo.
echo Memperbarui konfigurasi Bubblewrap...
call bubblewrap updateConfig --jdkPath "%JAVA_HOME%"
if errorlevel 1 goto failed
call bubblewrap updateConfig --androidSdkPath "%ANDROID_HOME%"
if errorlevel 1 goto failed

echo.
echo Menjalankan pemeriksaan Bubblewrap...
call bubblewrap doctor
echo.
echo Jika masih ada pesan ERROR, foto hasilnya dan kirim di chat.
echo Jangan jalankan bubblewrap init/build sebelum doctor bebas dari error JDK/SDK.
pause
exit /b 0

:failed
echo.
echo [GAGAL] Perintah Bubblewrap tidak berhasil. Kirim foto pesan error.
pause
exit /b 1
