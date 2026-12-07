@echo off
setlocal DisableDelayedExpansion

REM Use the batch file's directory for configuration and output.
pushd "%~dp0" || exit /b 1

set "SOURCE_CODE_DIR_NAME="
set "TARGET_ZIP_NAME="

if exist "D:\batting\.env" (
    for /f "usebackq eol=# tokens=1,* delims==" %%A in (".env") do (
        if /i "%%A"=="SOURCE_CODE_DIR_NAME" set "SOURCE_CODE_DIR_NAME=%%B"
        if /i "%%A"=="TARGET_ZIP_NAME" set "TARGET_ZIP_NAME=%%B"
    )
)

if not defined SOURCE_CODE_DIR_NAME goto config_error
if not defined TARGET_ZIP_NAME goto config_error

if not exist "%SOURCE_CODE_DIR_NAME%\" (
    mkdir "%SOURCE_CODE_DIR_NAME%" || goto operation_error
)

> "%SOURCE_CODE_DIR_NAME%\sample.txt" echo This is for learning
if errorlevel 1 goto operation_error

powershell -NoProfile -Command "Compress-Archive -LiteralPath $env:SOURCE_CODE_DIR_NAME -DestinationPath $env:TARGET_ZIP_NAME -Force -ErrorAction Stop"
if errorlevel 1 goto operation_error

echo ZIP file "%TARGET_ZIP_NAME%" created successfully.
popd
pause
exit /b 0

:config_error
echo Error: Set SOURCE_CODE_DIR_NAME and TARGET_ZIP_NAME in .env.
goto failed

:operation_error
echo Error: Could not create the sample file or ZIP archive.

:failed
popd
pause
exit /b 1