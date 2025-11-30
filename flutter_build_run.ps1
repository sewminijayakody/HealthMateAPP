#!/usr/bin/env pwsh
# Flutter build and run script that bypasses the Flutter APK detection issue

param(
    [string]$Mode = "debug",
    [string]$Device = "R5CX94274JZ"
)

$rootDir = Get-Location
$androidDir = Join-Path $rootDir "android"
$adbPath = "C:\Users\sewmi\AppData\Local\Android\Sdk\platform-tools\adb.exe"

Write-Host "Building $Mode APK..." -ForegroundColor Cyan

# Build the APK
if ($Mode -eq "debug") {
    Push-Location $androidDir
    & .\gradlew.bat assembleDebug
    Pop-Location
    $apkPath = Join-Path $androidDir "app\build\outputs\apk\debug\app-debug.apk"
    $packageName = "com.example.health_mate"
} else {
    Push-Location $androidDir
    & .\gradlew.bat assembleRelease
    Pop-Location
    $apkPath = Join-Path $androidDir "app\build\outputs\apk\release\app-release.apk"
    $packageName = "com.example.health_mate"
}

if (Test-Path $apkPath) {
    Write-Host "APK built successfully at: $apkPath" -ForegroundColor Green
    
    Write-Host "Installing APK on device..." -ForegroundColor Cyan
    & $adbPath install -r $apkPath
    
    Write-Host "Launching app..." -ForegroundColor Cyan
    & $adbPath shell am start -n "$packageName/.MainActivity"
    
    Write-Host "App launched successfully!" -ForegroundColor Green
} else {
    Write-Host "APK not found at: $apkPath" -ForegroundColor Red
    exit 1
}
