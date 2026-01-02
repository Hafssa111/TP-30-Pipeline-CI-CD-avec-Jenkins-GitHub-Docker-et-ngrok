@echo off
echo ========================================
echo Test de Deploiement - Pipeline CI/CD
echo ========================================
echo.

echo [1/4] Verification du conteneur...
docker ps --filter name=test-pos --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo.

echo [2/4] Test de l'application...
curl -s http://localhost:8585 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Application accessible sur http://localhost:8585
    echo Contenu de la reponse:
    curl -s http://localhost:8585
    echo.
) else (
    echo ❌ Application non accessible sur http://localhost:8585
)
echo.

echo [3/4] Logs du conteneur (10 dernieres lignes)...
docker logs --tail 10 test-pos 2>nul
echo.

echo [4/4] Informations systeme...
echo Port 8585 utilise:
netstat -an | findstr :8585
echo.
echo Conteneurs Docker actifs:
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Ports}}"

echo.
echo ========================================
echo Test de deploiement termine !
echo ========================================
pause
