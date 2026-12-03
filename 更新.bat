@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ==========================================
echo    AgentHub  -^>  GitHub
echo ==========================================
echo.

git rev-parse --git-dir >nul 2>nul
if errorlevel 1 goto :norepo

git add -A

echo --- changes ---
git status --short
echo.

git diff --cached --quiet
if not errorlevel 1 goto :nothing

set "MSG=%~1"
if not "%MSG%"=="" goto :havemsg
set "MSG=update %date% %time%"
:havemsg
git commit -m "%MSG%"
echo [committed]
goto :push

:nothing
echo [info] nothing to commit, sync only

:push
echo.
echo --- push to origin/main ---
git push origin main
if errorlevel 1 goto :pushfail

echo.
echo [DONE]
git log --oneline -1
echo.
pause
exit /b 0

:norepo
echo [ERROR] not a git repo
pause
exit /b 1

:pushfail
echo [FAILED] push failed - check network or proxy
pause
exit /b 1
