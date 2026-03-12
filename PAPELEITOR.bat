@echo off
chcp 65001
mode con: cols=55 lines=15
color 5F

:MENU
cls

echo  ▄▄▄· ▄▄▄·  ▄▄▄·▄▄▄ .▄▄▌  ▄▄▄ .▪  ▄▄▄▄▄      ▄▄▄  
echo ▐█ ▄█▐█ ▀█ ▐█ ▄█▀▄.▀·██•  ▀▄.▀·██ •██  ▪     ▀▄ █·
echo  ██▀·▄█▀▀█  ██▀·▐▀▀▪▄██▪  ▐▀▀▪▄▐█· ▐█.▪ ▄█▀▄ ▐▀▀▄ 
echo ▐█▪·•▐█ ▪▐▌▐█▪·•▐█▄▄▌▐█▌▐▌▐█▄▄▌▐█▌ ▐█▌·▐█▌.▐▌▐█•█▌
echo .▀    ▀  ▀ .▀    ▀▀▀ .▀▀▀  ▀▀▀ ▀▀▀ ▀▀▀  ▀█▄▀▪.▀  ▀
echo.
echo ▪  Cambia el nombre de tu Papelera de reciclaje  ▪
echo.
echo 1. Cambiar nombre de la Papelera
echo 2. Restaurar nombre original
echo 3. Salir
echo ============================
set /p opc=Elige una opcion (1-3): 

if "%opc%"=="1" goto CAMBIAR
if "%opc%"=="2" goto RESTAURAR
if "%opc%"=="3" exit
goto MENU

:CAMBIAR
set /p nuevo=Escribe el nuevo nombre para la Papelera: 
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID\{645FF040-5081-101B-9F08-00AA002F954E}" /ve /d "%nuevo%" /f
echo Nombre cambiado a "%nuevo%"
echo Reiniciando el explorador...
taskkill /f /im explorer.exe >nul
start explorer.exe
pause
goto MENU

:RESTAURAR
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID\{645FF040-5081-101B-9F08-00AA002F954E}" /ve /d "Papelera de reciclaje" /f
echo Nombre restaurado a "Papelera de reciclaje"
echo Reiniciando el explorador...
taskkill /f /im explorer.exe >nul
start explorer.exe
pause
goto MENU
