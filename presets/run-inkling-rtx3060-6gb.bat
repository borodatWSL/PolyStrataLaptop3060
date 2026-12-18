@echo off
title PolyStrata Inkling-2-Mini (RTX 3060 6GB / 8GB RAM / 32K)
setlocal
set "REPO_ROOT=%~dp0.."
cd /d "%REPO_ROOT%\terminal"

rem Disable artificial Windows WDDM/DXGI VRAM cap on display-less Optimus RTX 3060
set STRATA_WDDM_VRAM_FLOOR=0
set STRATA_VRAM_PHYSICAL=1

"%REPO_ROOT%\terminal\.venv\Scripts\python.exe" "%REPO_ROOT%\terminal\serve\server.py" ^
  "--engine" "strata" ^
  "--config" "%REPO_ROOT%\presets\laptop-rtx3060-6gb-8gb-inkling-ud-q2_k_xl.json" ^
  "--port" "8080"
if errorlevel 1 pause
