@echo off
chcp 65001 >nul
echo 推送更新到 GitHub（Cloudflare 会自动重新部署）
echo.
cd /d "%~dp0"
git add .
git commit -m "update: resume content"
git push origin main
echo.
echo 完成！等待 1-2 分钟 Cloudflare 自动更新。
pause
