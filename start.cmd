@echo off
cd /d "%~dp0"
set "PYTHON_APP=.runtime\py313\python.exe"
if not exist "%PYTHON_APP%" set "PYTHON_APP=python"
"%PYTHON_APP%" -B -m streamlit run app.py --server.address=127.0.0.1 --server.headless=true --theme.base=light --browser.gatherUsageStats=false
