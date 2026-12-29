@echo off
setlocal
cd /d "%~dp0"
set "TEMP=%~dp0temp"
set "TMP=%~dp0temp"
set "LARP_GAME_LANGUAGE=zh-CN"
set "LARP_CACHE_DIR=%~dp0cache"
set "LARP_DATA_DIR=%~dp0data"
set "WEBVIEW2_USER_DATA_FOLDER=%~dp0webview"
start "" "%~dp0tequila-launcher.exe"
endlocal
