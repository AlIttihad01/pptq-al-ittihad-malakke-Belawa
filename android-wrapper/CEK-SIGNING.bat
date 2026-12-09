@echo off
setlocal
cd /d "%~dp0"
set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot"
set "PATH=%JAVA_HOME%\bin;%PATH%"
set "KEYSTORE=%~dp0bank-mini-msa-release.keystore"

echo ==========================================
echo BANK MINI MSA - CEK SERTIFIKAT SIGNING
echo ==========================================
if not exist "%JAVA_HOME%\bin\keytool.exe" (
  echo [GAGAL] keytool tidak ditemukan. Periksa JDK 17.
  pause
  exit /b 1
)
if not exist "%KEYSTORE%" (
  echo [GAGAL] Keystore belum ada: %KEYSTORE%
  echo Buat signing key terlebih dahulu di komputer pengelola.
  pause
  exit /b 2
)
echo.
echo Keytool akan meminta password keystore secara lokal.
echo Cari bagian SHA256 pada hasil di bawah.
echo Cocokkan fingerprint itu dengan assetlinks.json setelah memastikan
echo apakah Play App Signing memakai sertifikat upload atau app signing.
echo.
call "%JAVA_HOME%\bin\keytool.exe" -list -v -keystore "%KEYSTORE%" -alias "bank-mini-msa"
echo.
pause
