@echo off
chcp 65001 >nul
cd /d "%~dp0"
setlocal enabledelayedexpansion

echo ==========================================
echo   发布到 https://shjdxs123456.github.io/
echo ==========================================
echo.

echo [1/3] 本次改动：
git status --short
echo.

set "MSG="
set /p "MSG=提交说明（直接回车用默认）: "
if "!MSG!"=="" set "MSG=更新文章 %date% %time%"

git add -A
git commit -m "!MSG!"
if errorlevel 1 (
    echo.
    echo 没有需要发布的改动，已退出。
    pause
    exit /b 0
)

echo.
echo [2/3] 推送到 GitHub...
git push
if errorlevel 1 (
    echo.
    echo 推送失败：检查网络，或确认 SSH 密钥是否还在。
    pause
    exit /b 1
)

echo.
echo [3/3] 完成。GitHub Actions 正在构建，约 1 分钟后刷新：
echo        https://shjdxs123456.github.io/
echo        构建进度：https://github.com/shjdxs123456/shjdxs123456.github.io/actions
pause