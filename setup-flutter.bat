@echo off
echo EduBell Pro - Flutter Setup
echo ==========================
echo.

set FLUTTER_DIR=%USERPROFILE%\flutter
set ZIP_PATH=%TEMP%\flutter.zip
set DOWNLOAD_URL=https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.24.0-stable.zip

REM Check if Flutter exists
if exist "%FLUTTER_DIR%\bin\flutter.bat" (
    echo [OK] Flutter already installed
    goto :verify
)

REM Create directory
if not exist "%FLUTTER_DIR%" mkdir "%FLUTTER_DIR%"

REM Download Flutter
echo [1/3] Downloading Flutter SDK...
echo       This may take a few minutes...
powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%DOWNLOAD_URL%' -OutFile '%ZIP_PATH%' -UseBasicParsing"

if %ERRORLEVEL% neq 0 (
    echo [ERROR] Download failed!
    echo Please download manually from: https://flutter.dev/docs/get-started/install/windows
    pause
    exit /b 1
)

echo [OK] Download complete

REM Extract
echo [2/3] Extracting Flutter...
powershell -Command "Expand-Archive -Path '%ZIP_PATH%' -DestinationPath '%FLUTTER_DIR%' -Force"
del "%ZIP_PATH%"
echo [OK] Extraction complete

REM Add to PATH
echo [3/3] Adding Flutter to PATH...
setx PATH "%PATH%;%FLUTTER_DIR%\bin" >nul 2>&1

:verify
echo.
echo Verifying installation...
"%FLUTTER_DIR%\bin\flutter.bat" doctor

echo.
echo ==========================
echo Setup Complete!
echo Please restart this window and run:
echo   cd "C:\Users\SZ\Desktop\New folder (4)\edubell_pro\mobile"
echo   flutter pub get
echo   flutter run
echo.
pause
