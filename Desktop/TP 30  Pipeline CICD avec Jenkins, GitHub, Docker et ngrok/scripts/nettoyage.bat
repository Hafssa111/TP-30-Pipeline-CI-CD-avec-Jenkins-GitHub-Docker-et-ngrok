@echo off
echo ========================================
echo Script de Nettoyage - Pipeline CI/CD
echo ========================================
echo.

echo [1/4] Nettoyage des conteneurs Docker...
docker stop test-pos 2>nul
docker rm test-pos 2>nul
echo Conteneurs Docker nettoyes.

echo.
echo [2/4] Nettoyage des images Docker...
docker rmi lachgar/pos 2>nul
docker rmi votre-username/pos 2>nul
echo Images Docker nettoyeess.

echo.
echo [3/4] Nettoyage du cache Maven...
mvn clean 2>nul
echo Cache Maven nettoye.

echo.
echo [4/4] Nettoyage des fichiers temporaires Jenkins...
if exist "C:\ProgramData\Jenkins\.jenkins\workspace\my-project-spring-boot" (
    rmdir /s /q "C:\ProgramData\Jenkins\.jenkins\workspace\my-project-spring-boot" 2>nul
    echo Workspace Jenkins nettoye.
)

echo.
echo ========================================
echo Nettoyage complet termine !
echo ========================================
pause
