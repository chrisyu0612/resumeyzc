@echo off
chcp 65001 >nul
echo ========================================
echo   Cloudflare Pages 命令行部署
echo ========================================
echo.
cd /d "%~dp0"

echo [1/3] 生成 deploy-ready 部署包...
powershell -ExecutionPolicy Bypass -File "%~dp0build-deploy.ps1"
if errorlevel 1 (
    echo 生成失败
    pause
    exit /b 1
)

echo.
echo [2/3] 首次使用会打开浏览器，请登录 Cloudflare 并授权
echo.
call npx wrangler login
if errorlevel 1 (
    echo 登录失败，请重试
    pause
    exit /b 1
)

echo.
echo [3/3] 正在部署到 resumeyzc...
echo.
call npx wrangler pages deploy deploy-ready --project-name=resumeyzc --branch=main --commit-dirty=true

if errorlevel 1 (
    echo.
    echo 部署失败。请先在 Cloudflare 网页创建名为 resumeyzc 的 Pages 项目。
    pause
    exit /b 1
)

echo.
echo ========================================
echo   部署完成！
echo   访问: https://resumeyzc.pages.dev
echo ========================================
echo.
pause
