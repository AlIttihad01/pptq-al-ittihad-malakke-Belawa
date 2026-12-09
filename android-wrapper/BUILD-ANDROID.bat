@echo off
setlocal
cd /d "%~dp0"

set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot"
set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
set "ANDROID_SDK_ROOT=%ANDROID_HOME%"
set "PATH=%JAVA_HOME%\bin;%ANDROID_HOME%\platform-tools;%PATH%"

echo ==========================================
echo BANK MINI MSA - BUILD ANDROID RELEASE
echo ==========================================
echo.

if not exist "%JAVA_HOME%\bin\java.exe" (
  echo [GAGAL] JDK 17 tidak ditemukan: %JAVA_HOME%
  goto failed
)
if not exist "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" (
  echo [GAGAL] Android SDK Command-line Tools latest belum terpasang.
  echo Pasang melalui Android Studio ^> SDK Manager ^> SDK Tools.
  goto failed
)
if not exist "%ANDROID_HOME%\platform-tools\adb.exe" (
  echo [GAGAL] Android SDK Platform-Tools tidak ditemukan.
  goto failed
)
if not exist "%~dp0bank-mini-msa-release.keystore" (
  echo [GAGAL] Signing key belum ada: bank-mini-msa-release.keystore
  echo Buat dan simpan signing key secara lokal. Jangan kirim ke chat/GitHub.
  goto failed
)

echo [INFO] Versi Java:
java -version
echo.
echo [INFO] Versi Bubblewrap:
call bubblewrap --version
if errorlevel 1 goto failed

call bubblewrap updateConfig --jdkPath "%JAVA_HOME%"
if errorlevel 1 goto failed
call bubblewrap updateConfig --androidSdkPath "%ANDROID_HOME%"
if errorlevel 1 goto failed

echo.
echo [INFO] Pemeriksaan Bubblewrap...
call bubblewrap doctor
if errorlevel 1 goto failed

echo.
echo [INFO] Membuat / memperbarui proyek Android...
call bubblewrap update --manifest="%~dp0" --skipVersionUpgrade
if errorlevel 1 goto failed

echo.
echo [INFO] Membuat APK dan AAB bertanda tangan...
echo Masukkan password hanya pada prompt lokal Bubblewrap.
call bubblewrap build --manifest="%~dp0" --signingKeyPath="%~dp0bank-mini-msa-release.keystore" --signingKeyAlias="bank-mini-msa"
if errorlevel 1 goto failed

if not exist "%~dp0app-release-bundle.aab" (
  echo [GAGAL] Perintah selesai tetapi file AAB tidak ditemukan.
  goto failed
)
for %%A in ("%~dp0app-release-bundle.aab") do set "AABSIZE=%%~zA"
if "%AABSIZE%"=="0" (
  echo [GAGAL] File AAB kosong.
  goto failed
)

echo.
echo [BERHASIL] AAB ditemukan:
echo %~dp0app-release-bundle.aab
echo Ukuran: %AABSIZE% bytes
echo.
echo CATATAN: AAB tetap harus diuji dan diverifikasi sebelum diunggah ke Play Console.
pause
exit /b 0

:failed
echo.
echo [BELUM SELESAI] Build tidak berhasil atau prasyarat belum lengkap.
echo Periksa pesan di atas. Jangan menghapus atau mengganti signing key yang sudah dipakai.
pause
exit /b 1
