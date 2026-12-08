@echo off

REM Extract the ZIP file
powershell -NoProfile -Command "Expand-Archive -Path 'Testing.zip' -DestinationPath '.' -Force"

REM Check whether extraction was successful
if errorlevel 1 (
    echo Extraction failed.
    pause
    exit /b 1
)

echo ZIP file extracted successfully.

REM Display the extracted file content
type Testing\test.txt

pause