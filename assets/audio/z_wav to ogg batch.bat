setlocal enabledelayedexpansion

:: Set source to the directory where this .bat file is located
set "SOURCE_DIR=%~dp0"
set "SOURCE_DIR=%SOURCE_DIR:~0,-1%"

:: Set output folder inside the source directory
set "OUTPUT_ROOT=%SOURCE_DIR%\Output"

echo Scanning for WAVs in: "%SOURCE_DIR%"
echo Outputting to: "%OUTPUT_ROOT%"
echo.

for /r "%SOURCE_DIR%" %%F in (*.wav) do (
    set "FILE_PATH=%%~dpF"
    set "FILE_NAME=%%~nF"
    
    :: Skip anything already inside the Output folder
    echo "!FILE_PATH!" | findstr /i /c:"%OUTPUT_ROOT%" >nul
    if errorlevel 1 (
        :: Remove trailing backslash from current file's path
        set "REL_PATH=!FILE_PATH:~0,-1!"
        
        :: Strip the SOURCE_DIR prefix to get the relative subfolder path
        call set "REL_PATH=%%REL_PATH:!SOURCE_DIR!=%%"
        
        :: Construct the mirrored directory + dedicated subfolder named after the WAV
        set "TARGET_DIR=%OUTPUT_ROOT%!REL_PATH!\!FILE_NAME!"
        
        if not exist "!TARGET_DIR!" (
            mkdir "!TARGET_DIR!"
        )
        
        echo Converting: "%%F"
        ffmpeg -i "%%F" -c:a libvorbis -q:a 5 "!TARGET_DIR!\!FILE_NAME!.ogg" -hide_banner -loglevel error
    )
)

echo.
echo All conversions complete!
pause
