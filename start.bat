@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8001

rem Find Python: "py" launcher first, then "python"
set PY=
where py >nul 2>nul && set PY=py
if not defined PY where python >nul 2>nul && set PY=python
if not defined PY (
  echo Python not found. Install it from https://www.python.org/downloads/ and tick "Add python.exe to PATH".
  pause
  exit /b 1
)

rem Install the two libraries the preview needs (only if missing)
%PY% -c "import yaml, markdown" 2>nul || %PY% -m pip install --user pyyaml markdown

rem Open the browser a few seconds later, when the site is built
start "" /b cmd /c "timeout /t 4 /nobreak >nul & start "" http://localhost:%PORT%"

%PY% tools\serve.py %PORT%
pause
