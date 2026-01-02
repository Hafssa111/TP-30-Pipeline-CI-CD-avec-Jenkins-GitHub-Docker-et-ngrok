@echo off
echo ========================================
echo Demarrage de ngrok pour Jenkins
echo ========================================
echo.

echo Verification que Jenkins est accessible...
curl -s http://localhost:8080 >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Jenkins n'est pas accessible sur http://localhost:8080
    echo Veuillez demarrer Jenkins d'abord
    pause
    exit /b 1
)

echo ✅ Jenkins accessible, demarrage de ngrok...
echo.

echo Lancement de ngrok...
ngrok http 8080

echo.
echo ngrok a ete arrete.
pause
