@echo off
title Cargando COMUNAPP - Panaderia Comunal
cd /d "%~dp0"

:: 1. Iniciar el servidor en segundo plano (minimizado)
start /min cmd /c "python -m streamlit run run_app.py --server.port 8501 --server.headless true"

:: 2. Tiempo de espera (5 segundos) para que el servidor "levante"
echo Esperando que el sistema despierte...
timeout /t 5 /nobreak >nul

:: 3. Abrir en modo Aplicación (limpio, como en tu foto)
:: Intentar con Google Chrome (si lo tienes instalado)
start chrome --app=http://localhost:8501

:: Si usas Microsoft Edge, usa esta linea en lugar de la anterior:
:: start msedge --app=http://localhost:8501

exit