@echo off
chcp 65001 >nul
echo ============================================
echo   Push 25d-story-video-studio to GitHub
echo ============================================
echo.
where git >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Git belum terinstall.
    echo Install dulu pakai: winget install Git.Git
    pause
    exit /b 1
)
set /p REPO_URL=Masukkan URL repo GitHub kosong (contoh: https://github.com/username/25d-story-video-studio.git): 
if "%REPO_URL%"=="" (
    echo [ERROR] URL repo tidak boleh kosong.
    pause
    exit /b 1
)
if not exist .git (
    git init
)
git add .
git commit -m "Initial commit: add 25d-story-video-studio skill"
git branch -M main
git remote remove origin >nul 2>nul
git remote add origin "%REPO_URL%"
git push -u origin main
echo.
echo Selesai! Cek repo GitHub kamu.
pause
