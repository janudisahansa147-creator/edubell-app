# EduBell Pro - Flutter Setup Script
# Run this script as Administrator to set up Flutter

Write-Host "EduBell Pro - Flutter Setup" -ForegroundColor Cyan
Write-Host "==========================" -ForegroundColor Cyan

# 1. Create Flutter directory
$flutterDir = "$env:USERPROFILE\flutter"
if (Test-Path $flutterDir) {
    Write-Host "[OK] Flutter directory already exists" -ForegroundColor Green
} else {
    Write-Host "[1/4] Creating Flutter directory..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $flutterDir -Force | Out-Null
}

# 2. Download Flutter SDK
$zipPath = "$env:TEMP\flutter.zip"
$downloadUrl = "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.24.0-stable.zip"

if (Test-Path "$flutterDir\bin\flutter.bat") {
    Write-Host "[OK] Flutter already installed" -ForegroundColor Green
} else {
    Write-Host "[2/4] Downloading Flutter SDK (this may take a few minutes)..." -ForegroundColor Yellow
    Write-Host "      URL: $downloadUrl" -ForegroundColor Gray
    
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $downloadUrl -OutFile $zipPath -UseBasicParsing -TimeoutSec 600
        Write-Host "[OK] Download complete" -ForegroundColor Green
        
        # 3. Extract Flutter
        Write-Host "[3/4] Extracting Flutter..." -ForegroundColor Yellow
        Expand-Archive -Path $zipPath -DestinationPath $flutterDir -Force
        Write-Host "[OK] Extraction complete" -ForegroundColor Green
        
        # Clean up zip
        Remove-Item $zipPath -Force -ErrorAction SilentlyContinue
    } catch {
        Write-Host "[ERROR] Download failed: $_" -ForegroundColor Red
        Write-Host "Please download manually from: https://flutter.dev/docs/get-started/install/windows" -ForegroundColor Yellow
        exit 1
    }
}

# 3. Add Flutter to PATH
$flutterBin = "$flutterDir\bin"
$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")

if ($currentPath -like "*$flutterBin*") {
    Write-Host "[OK] Flutter already in PATH" -ForegroundColor Green
} else {
    Write-Host "[4/4] Adding Flutter to PATH..." -ForegroundColor Yellow
    [Environment]::SetEnvironmentVariable("Path", "$currentPath;$flutterBin", "User")
    $env:Path = "$env:Path;$flutterBin"
    Write-Host "[OK] Flutter added to PATH" -ForegroundColor Green
}

# 4. Verify installation
Write-Host ""
Write-Host "Verifying Flutter installation..." -ForegroundColor Yellow
& "$flutterDir\bin\flutter" doctor

Write-Host ""
Write-Host "==========================" -ForegroundColor Cyan
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "Please restart PowerShell/terminal and run:" -ForegroundColor Yellow
Write-Host "  cd 'C:\Users\SZ\Desktop\New folder (4)\edubell_pro\mobile'" -ForegroundColor Cyan
Write-Host "  flutter pub get" -ForegroundColor Cyan
Write-Host "  flutter run" -ForegroundColor Cyan
Write-Host ""
