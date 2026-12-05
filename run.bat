@echo off
rem Launch agy-manager inside the project's virtual environment.
setlocal

set "SCRIPT_DIR=%~dp0"
set "VENV_DIR=%SCRIPT_DIR%.venv"

if not exist "%VENV_DIR%\Scripts\python.exe" (
    echo error: virtual environment not found at %VENV_DIR% 1>&2
    echo create it with: python -m venv .venv ^&^& .venv\Scripts\pip install -r requirements.txt 1>&2
    exit /b 1
)

call "%VENV_DIR%\Scripts\activate.bat"
python "%SCRIPT_DIR%manager.py" %*
exit /b %ERRORLEVEL%
