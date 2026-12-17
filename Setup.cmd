@echo off
setlocal
cd /d "%~dp0" || goto fail
if exist ".venv\Scripts\python.exe" goto check
if exist ".venv" goto wrong
py -3.11 -c "import sys; assert sys.version_info[:2]==(3,11) and sys.maxsize>2**32" 2>nul
if errorlevel 1 goto fallback
py -3.11 -m venv .venv || goto fail
goto check
:fallback
python -c "import sys; assert sys.version_info[:2]==(3,11) and sys.maxsize>2**32" || goto wrong
python -m venv .venv || goto fail
:check
".venv\Scripts\python.exe" -c "import sys; print(sys.version); assert sys.version_info[:2]==(3,11) and sys.maxsize>2**32 and sys.prefix!=sys.base_prefix" || goto wrong
".venv\Scripts\python.exe" -m pip install -r requirements.txt || goto fail
".venv\Scripts\python.exe" -c "import PySide6.QtWidgets, numpy, faster_whisper, pyaudiowpatch" || goto fail
echo SpeakBridgeAI ready.
for /f "delims=" %%P in ('powershell.exe -NoProfile -Command "Get-Process -Name pycharm64,pycharm -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty Path"') do if exist "%%P" (
 start "" "%%P" "%CD%"
 exit /b 0
)
for %%D in ("%ProgramFiles%\JetBrains" "%LOCALAPPDATA%\Programs" "%LOCALAPPDATA%\JetBrains\Toolbox\apps") do (
 for /d %%P in ("%%~D\PyCharm*") do if exist "%%~fP\bin\pycharm64.exe" (
  start "" "%%~fP\bin\pycharm64.exe" "%CD%"
  exit /b 0
 )
)
echo In PyCharm select File - Open and choose this folder
echo %CD%
pause
exit /b 0
:wrong
echo Python 3.11 x64 required. Check Python and any existing .venv.
:fail
echo Setup stopped. Check the message above.
pause
exit /b 1
