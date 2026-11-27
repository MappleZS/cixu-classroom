@echo off
setlocal
title 词序 · 通用课堂英语提问系统（便携免还原版）

set "BASE_DIR=%~dp0"
set "HTML_FILE=%BASE_DIR%cixu_universal.html"
set "DATA_DIR=%BASE_DIR%browser_data"

if not exist "%HTML_FILE%" (
    echo [错误] 未找到 cixu_universal.html，请先将压缩包完整解压后再双击运行！
    pause
    exit /b 1
)

if not exist "%DATA_DIR%" mkdir "%DATA_DIR%"

set "BROWSER="

rem 1. 优先检测同级目录 browser 文件夹内的便携浏览器
if exist "%BASE_DIR%browser\msedge.exe" set "BROWSER=%BASE_DIR%browser\msedge.exe"
if not defined BROWSER if exist "%BASE_DIR%browser\chrome.exe" set "BROWSER=%BASE_DIR%browser\chrome.exe"

rem 2. 检测 Microsoft Edge（兼容 32 位 / 64 位 Win7 与 Win10/11）
if not defined BROWSER if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"

rem 3. 检测 Google Chrome
if not defined BROWSER if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%LocalAppData%\Google\Chrome\Application\chrome.exe" set "BROWSER=%LocalAppData%\Google\Chrome\Application\chrome.exe"

rem 4. 检测 360 极速浏览器
if not defined BROWSER if exist "%LocalAppData%\360Chrome\Chrome\Application\360chrome.exe" set "BROWSER=%LocalAppData%\360Chrome\Chrome\Application\360chrome.exe"
if not defined BROWSER if exist "%LocalAppData%\360ChromeX\Chrome\Application\360ChromeX.exe" set "BROWSER=%LocalAppData%\360ChromeX\Chrome\Application\360ChromeX.exe"
if not defined BROWSER if exist "%ProgramFiles%\360\360Chrome\Chrome\Application\360chrome.exe" set "BROWSER=%ProgramFiles%\360\360Chrome\Chrome\Application\360chrome.exe"

if defined BROWSER goto :launch

echo [提示] 未检测到 Edge / Chrome / 360极速浏览器，将使用默认浏览器打开。
echo 注意：使用默认浏览器时记录会保存在 C 盘，课后请点击右上角「数据」导出备份。
start "" "%HTML_FILE%"
pause
exit /b 0

:launch
start "" "%BROWSER%" --user-data-dir="%DATA_DIR%" --no-first-run --no-default-browser-check --disable-first-run-ui "%HTML_FILE%"
exit /b 0
