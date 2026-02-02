@echo off
echo ===============================================
echo Iniciando servidor local para VR Environment
echo ===============================================
echo.

REM Verificar si Python está instalado
where python >nul 2>nul
if %errorlevel% == 0 (
    echo ✓ Python detectado
    echo.
    echo Iniciando servidor en http://localhost:8000
    echo Presiona CTRL+C para detener el servidor
    echo.
    python -m http.server 8000
    goto fin
)

REM Si no hay Python, intentar con Node.js
where node >nul 2>nul
if %errorlevel% == 0 (
    echo ✓ Node.js detectado
    echo.
    echo Iniciando servidor con http-server
    echo.
    npx http-server -p 8000 -o
    goto fin
)

REM Si no hay nada, mostrar instrucciones
echo ✗ No se encontró Python ni Node.js
echo.
echo Opciones:
echo 1. Instala Python desde https://python.org
echo 2. Instala Node.js desde https://nodejs.org
echo 3. O simplemente abre index.html directamente en tu navegador
echo.
echo Alternativamente, usa cualquier otro servidor web:
echo   - Live Server (extensión VS Code)
echo   - Apache, Nginx, IIS
echo   - Cualquier otro servidor HTTP

:fin
pause
