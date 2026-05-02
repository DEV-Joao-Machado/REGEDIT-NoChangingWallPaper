@echo off
color F
chcp 65001
cls

NET SESSION >nul 2>&1
if %errorlevel% neq 0 (
echo.
echo O programa não foi inicializado como ADMINISTRADOR
echo.
echo Deseja solicitar permissão ao administrador?
echo.
echo [S/N]
echo.
choice /c SN /n
if errorlevel 2 (
pause
exit /b
)
else >nul 2>&1 (
powershell -command " start-process '%~f0' -Verb RunAs"
exit /b 
)
)

echo.
echo  _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
echo.
echo    T.I R2X PAPEL DE PAREDE
echo  _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
echo.

setlocal
set "DIR=%~dp0"

set "IMG_PATH=%DIR%wp.png"

set IMG_PATH=%IMG_PATH:"=%

REG ADD "HKCU\Control Panel\Desktop" /V Wallpaper /T REG_SZ /F /D "%IMG_PATH%" >nul

REG ADD "HKCU\Control Panel\Desktop" /V WallpaperStyle /T REG_SZ /F /D 2 >nul

REG ADD "HKCU\Control Panel\Desktop" /V TileWallpaper /T REG_SZ /F /D 0 >nul

RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters

echo.
endlocal

timeout /t 1 >nul

echo Alterando Regidit: HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop

timeout /t 1 >nul

echo Adicionando Propriedades:  /v = NoChangingWallPaper /t = REG_DWORD /d = 1 /f = true
echo Aguarde...
echo.
echo.

timeout /t 1 >nul

reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v NoChangingWallPaper >nul 2>&1

if %errorlevel%==0 (
echo.
echo ERRO
echo O arquivo "NoChangingWallPaper" ja existe no regedit.
echo Deseja deletar o arquivo para DESBLOQUEAR o wallpaper? [S/N] 
echo.

choice /c SN /n

if errorlevel 2 (
echo.
pause
exit /b

)

if errorlevel 1 (
echo.
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v NoChangingWallPaper /f
echo.
taskkill /f /im SystemSettings.exe >nul 2>&1
pause
exit /b
)
) else (
echo.
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" /v NoChangingWallPaper /t REG_DWORD /d 1 /f
echo.
taskkill /f /im SystemSettings.exe >nul 2>&1
pause
exit /b
)
