@echo off
echo ========================================
echo Script de Verification - Pipeline CI/CD
echo ========================================
echo.

set all_good=1

echo [1/6] Verification Java...
java -version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Java: OK
    java -version
) else (
    echo ❌ Java: Non installe ou non configure
    set all_good=0
)
echo.

echo [2/6] Verification Git...
git --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Git: OK
    git --version
) else (
    echo ❌ Git: Non installe
    set all_good=0
)
echo.

echo [3/6] Verification Docker...
docker --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Docker: OK
    docker --version
) else (
    echo ❌ Docker: Non installe ou non demarre
    set all_good=0
)
echo.

echo [4/6] Verification Maven...
mvn --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Maven: OK
    mvn --version
) else (
    echo ❌ Maven: Non installe
    set all_good=0
)
echo.

echo [5/6] Verification Jenkins...
curl -s http://localhost:8080 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Jenkins: Accessible sur http://localhost:8080
) else (
    echo ❌ Jenkins: Non accessible sur http://localhost:8080
    set all_good=0
)
echo.

echo [6/6] Verification ngrok...
ngrok version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ ngrok: OK
    ngrok version
) else (
    echo ❌ ngrok: Non installe ou non dans le PATH
    set all_good=0
)
echo.

echo ========================================
if %all_good% equ 1 (
    echo ✅ TOUS LES COMPOSANTS SONT OK !
    echo Vous pouvez commencer le TP.
) else (
    echo ❌ CERTAINS COMPOSANTS MANQUENT
    echo Veuillez installer les elements marques avec ❌
)
echo ========================================
echo.
pause
