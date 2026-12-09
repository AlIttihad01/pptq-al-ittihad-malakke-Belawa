@echo off
setlocal
cd /d "%~dp0"

set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot"
set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
set "ANDROID_SDK_ROOT=%ANDROID_HOME%"
set "PATH=%JAVA_HOME%\bin;%ANDROID_HOME%\platform-tools;%PATH%"

echo ==========================================
echo BANK MINI MSA - PEMERIKSAAN ANDROID v3
echo ==========================================
echo.

if not exist "%JAVA_HOME%\bin\java.exe" (
  echo [GAGAL] JDK 17 tidak ditemukan:
  echo %JAVA_HOME%
  echo Periksa kembali lokasi JDK 17.
  echo.
  pause
  exit /b 1
)

if not exist "%ANDROID_HOME%\platform-tools\adb.exe" (
  echo [GAGAL] Android SDK Platform-Tools tidak ditemukan:
  echo %ANDROID_HOME%\platform-tools
  echo.
  pause
  exit /b 2
)

if not exist "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" (
  echo [GAGAL] sdkmanager.bat tidak ditemukan di:
  echo %ANDROID_HOME%\cmdline-tools\latest\bin
  echo.
  echo Pastikan Android SDK Command-line Tools (latest) sudah terpasang.
  echo.
  pause
  exit /b 3
)

echo [OK] JDK 17 ditemukan.
echo [OK] Android SDK Platform-Tools ditemukan.
echo [OK] Android SDK Command-line Tools ditemukan.
echo.
echo Versi Java:
java -version
if errorlevel 1 goto failed

echo.
echo Versi Android SDK Manager:
call "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" --version
if errorlevel 1 goto failed

echo.
echo Memperbarui konfigurasi Bubblewrap...
call bubblewrap updateConfig --jdkPath "%JAVA_HOME%"
if errorlevel 1 goto failed
call bubblewrap updateConfig --androidSdkPath "%ANDROID_HOME%"
if errorlevel 1 goto failed

echo.
echo Menjalankan pemeriksaan Bubblewrap...
call bubblewrap doctor
if errorlevel 1 goto failed

echo.
echo [BERHASIL] Pemeriksaan JDK, SDK, dan Bubblewrap lulus.
echo Berikutnya: pastikan signing key permanen tersedia sebelum BUILD-ANDROID.
pause
exit /b 0

:failed
echo.
echo [GAGAL] Pemeriksaan tidak lulus atau tidak selesai.
echo Jangan jalankan BUILD-ANDROID sebelum error diperbaiki.
echo Foto pesan di atas untuk dianalisis.
pause
exit /b 1
