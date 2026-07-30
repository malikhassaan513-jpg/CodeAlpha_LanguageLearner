Write-Host "LinguaLearn - Language Learning App Setup" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Check Flutter
$flutterCheck = Get-Command "flutter" -ErrorAction SilentlyContinue
if (-not $flutterCheck) {
    Write-Host "Flutter is not installed. Please install Flutter SDK first:" -ForegroundColor Yellow
    Write-Host "https://docs.flutter.dev/get-started/install" -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ Flutter found: $(flutter --version | Select-Object -First 1)" -ForegroundColor Green
Write-Host ""

# Get dependencies
Write-Host "Installing dependencies..." -ForegroundColor Cyan
flutter pub get

Write-Host ""
Write-Host "Setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "To run on Android device/emulator:" -ForegroundColor Cyan
Write-Host "  flutter run" -ForegroundColor White
Write-Host ""
Write-Host "To run on web:" -ForegroundColor Cyan
Write-Host "  flutter run -d chrome" -ForegroundColor White
Write-Host ""
Write-Host "To build APK:" -ForegroundColor Cyan
Write-Host "  flutter build apk" -ForegroundColor White
