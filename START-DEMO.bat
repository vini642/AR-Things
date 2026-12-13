@echo off
title 4D Game Engine - Local Demo
cd /d "%~dp0"
echo Starting the 4D Game Engine demo...
echo.
where py >nul 2>nul
if %errorlevel%==0 (
    start "" http://localhost:8000/demo/
    py -m http.server 8000
) else (
    where python >nul 2>nul
    if %errorlevel%==0 (
        start "" http://localhost:8000/demo/
        python -m http.server 8000
    ) else (
        echo Python was not found. Install Python or run:
        echo   python -m http.server 8000
        pause
    )
)
