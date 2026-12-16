@echo off
chcp 936 >nul
setlocal
cd /d "%~dp0"
set "EXE=%~dp0桌面歌词.exe"
if not exist "%EXE%" (
  echo 找不到 桌面歌词.exe，请把本文件和 桌面歌词.exe 放在同一文件夹。
  pause
  exit /b 1
)
reg add "HKCU\Software\Classes\desklyrics" /ve /t REG_SZ /d "URL:DesktopLyrics" /f >nul
reg add "HKCU\Software\Classes\desklyrics" /v "URL Protocol" /t REG_SZ /d "" /f >nul
reg add "HKCU\Software\Classes\desklyrics\shell\open\command" /ve /t REG_SZ /d "\"%EXE%\"" /f >nul
if errorlevel 1 (
  echo 注册失败：可能被安全软件拦截，或没有权限。
  pause
  exit /b 1
)
echo 注册完成：网页上的「桌面歌词」按钮现在可以启动
echo   "%EXE%"
echo 如果以后移动了文件夹，重新运行一次本文件即可。
pause