@echo off

REM Create a directory
mkdir Testing

REM Create an empty file
type nul > Testing\test.txt

REM Write a line into the file
echo This is for Testing> Testing\test.txt

REM Compress the directory into a ZIP file
powershell -NoProfile -Command "Compress-Archive -Path 'Testing' -DestinationPath 'Testing.zip' -Force"

echo ZIP file created successfully.

aws s3 cp "C:\Users\navee\Downloads\Testing.zip" s3://nithya-backup

echo Backup completed.
exit /b 0

