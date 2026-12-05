@echo off
setlocal enabledelayedexpansion

set "OUTPUT_ROOT=%~dp0Output"

if not exist "%OUTPUT_ROOT%" (
    echo Output folder not found!
    pause
    exit /b
)

echo Moving .ogg files to parent folders and removing dedicated subfolders...
echo.

for /r "%OUTPUT_ROOT%" %%F in (*.ogg) do (
    set "FILE_NAME=%%~nF"
    set "CURRENT_DIR=%%~dpF"
    set "CURRENT_DIR=!CURRENT_DIR:~0,-1!"
    
    :: Check if the immediate folder name matches the .ogg file name
    for %%D in ("!CURRENT_DIR!") do set "FOLDER_NAME=%%~nxD"
    
    if /i "!FOLDER_NAME!"=="!FILE_NAME!" (
        echo Moving: "%%~nxF"
        move /y "%%F" "!CURRENT_DIR!\..\" >nul
        rmdir "!CURRENT_DIR!" 2>nul
    )
)

echo.
echo Cleanup complete!
pause
