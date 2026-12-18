@echo off
rem Weed Timer - portable launcher. Opens the timer in its own app window (no install).
set "APP=%~dp0WeedTimer.html"
where msedge >nul 2>nul && (start "" msedge --app="file:///%APP:\=/%" --window-size=900,900 & exit /b)
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (start "" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" --app="file:///%APP:\=/%" --window-size=900,900 & exit /b)
if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" (start "" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" --app="file:///%APP:\=/%" --window-size=900,900 & exit /b)
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --app="file:///%APP:\=/%" --window-size=900,900 & exit /b)
start "" "%APP%"
