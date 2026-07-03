@echo off
chcp 65001 >nul
set GH=%TEMP%\gh-cli\bin\gh.exe

echo ========================================
echo   GitHub 仓库创建与推送
echo ========================================
echo.

cd /d "%~dp0"

if not exist "%GH%" (
    echo 正在下载 GitHub CLI...
    powershell -ExecutionPolicy Bypass -Command "$v='2.65.0'; $z=\"$env:TEMP\gh.zip\"; $d=\"$env:TEMP\gh-cli\"; Invoke-WebRequest -Uri \"https://github.com/cli/cli/releases/download/v$v/gh_${v}_windows_amd64.zip\" -OutFile $z; Expand-Archive $z $d -Force"
)

echo [1/4] 登录 GitHub（浏览器会打开，请授权）
echo.
"%GH%" auth login -h github.com -p https -w
if errorlevel 1 (
    echo 登录失败
    pause
    exit /b 1
)

echo.
echo [2/4] 初始化 Git 仓库...
if not exist ".git" git init
git add .
git commit -m "init: personal resume site" 2>nul
if errorlevel 1 (
    git add .
    git commit -m "update: personal resume site"
)

echo.
echo [3/4] 创建 GitHub 仓库 resumeyzc 并推送...
for /f "delims=" %%i in ('"%GH%" api user -q .login') do set GHUSER=%%i
"%GH%" repo create resumeyzc --public --source=. --remote=origin --push
if errorlevel 1 (
    echo.
    echo 若仓库已存在，尝试直接推送...
    git remote remove origin 2>nul
    git remote add origin https://github.com/%GHUSER%/resumeyzc.git
    git branch -M main
    git push -u origin main
)

echo.
echo [4/4] 完成！
echo.
for /f "delims=" %%i in ('"%GH%" api user -q .login') do set GHUSER=%%i
echo GitHub 仓库: https://github.com/%GHUSER%/resumeyzc
echo.
echo 下一步：在 Cloudflare 连接 GitHub
echo   1. Cloudflare - Workers 和 Pages - resumeyzc
echo   2. 设置 - 构建和部署 - 连接 Git
echo   3. 选择 resumeyzc 仓库，分支 main
echo   4. 构建命令留空，输出目录填 /
echo.
pause
