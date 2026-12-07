@echo off

REM Define variables
set "SOURCE_CODE_DIR_NAME=learning"
set "TARGET_ZIP_NAME=learning.zip"

REM Create a directory
mkdir "%SOURCE_CODE_DIR_NAME%"

REM Create an empty file
type nul > "%SOURCE_CODE_DIR_NAME%\sample.txt"

REM Write a line into the file
echo This is for learning> "%SOURCE_CODE_DIR_NAME%\sample.txt"

REM Compress the directory into a ZIP file
powershell -NoProfile -Command "Compress-Archive -Path '%SOURCE_CODE_DIR_NAME%' -DestinationPath '%TARGET_ZIP_NAME%' -Force"

echo ZIP file "%TARGET_ZIP_NAME%" created successfully.

pause