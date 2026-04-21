@echo off
chcp 65001 >/dev/null
echo ============================================
echo  Builder Brain - 更新所有 Submodule
echo  %date% %time%
echo ============================================

cd /d "C:\Users\c0985\OneDrive\Desktop\Myfolder\maiagent-builder-brain"

echo.
echo [1/2] 更新 builder-brain 主 repo...
git pull origin main
if %errorlevel% neq 0 (
    echo [ERROR] git pull 失敗
    pause
    exit /b 1
)

echo.
echo [2/2] 更新所有 submodule 至最新 main...
git submodule update --remote --merge
if %errorlevel% neq 0 (
    echo [ERROR] submodule update 失敗
    pause
    exit /b 1
)

echo.
echo ============================================
echo  完成！所有 submodule 已更新至最新 main
echo  %date% %time%
echo ============================================
