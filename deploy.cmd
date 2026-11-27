# deploy.cmd — one-command deploy for outreach-demo
# Usage: deploy.cmd <github-username>
# Creates repo <username>/outreach-demo on GitHub and pushes the demo.
# Requires: gh CLI (https://cli.github.com) logged in, or a browser for manual creation.

@echo off
setlocal
cd /d "%~dp0"

if "%~1"=="" (
  echo Usage: deploy.cmd ^<github-username^>
  exit /b 1
)

set USER=%~1

where gh >nul 2>nul
if %errorlevel%==0 (
  echo [gh] creating repo and pushing...
  gh repo create outreach-demo --public --source=. --push --description "Demo: appointment booking bot landing" 2>nul
  if errorlevel 1 (
    echo [gh] repo may exist — pushing to it
    git remote add origin https://github.com/%USER%/outreach-demo.git 2>nul
    git push -u origin main
  )
  echo.
  echo Enable Pages: https://github.com/%USER%/outreach-demo/settings/pages
  echo   Source: Deploy from a branch - main - /root - Save
  echo Live URL in ~1 min: https://%USER%.github.io/outreach-demo/
  exit /b 0
)

echo gh CLI not found. Manual path:
echo  1. Create repo: https://github.com/new  name: outreach-demo  public  no readme
echo  2. Run:
echo     git init -b main
echo     git add .
echo     git commit -m "demo landing"
echo     git remote add origin https://github.com/%USER%/outreach-demo.git
echo     git push -u origin main
echo  3. Enable Pages: https://github.com/%USER%/outreach-demo/settings/pages
echo     Source: Deploy from a branch - main - /root - Save
echo  4. Live URL in ~1 min: https://%USER%.github.io/outreach-demo/
