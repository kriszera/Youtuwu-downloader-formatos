@echo off
setlocal

title Youtuwu 

where yt-dlp >nul 2>nul
if errorlevel 1 (
    echo Instalando ytp-dl por favor espere :3  ...
    winget install yt-dlp
)

set /p "URL=Escriba el enlace para iniciar la descarga: "
if "%URL%"=="" (
    echo Debes poner un enlace :3 .
    pause
    exit /b 1
)

echo.
echo Selecciona el formato de descarga:
echo 1. MP4 (video)
echo 2. MP3 (audio)
set /p "FORMAT=Elige 1 o 2: "

if "%FORMAT%"=="1" (
    echo.
    echo Descargando video en MP4, espera...
    yt-dlp -f "bv*[ext=mp4]+ba[ext=m4a]/b[ext=mp4]" --merge-output-format mp4 -o "%%(title)s [%%(id)s].%%(ext)s" "%URL%"
) else if "%FORMAT%"=="2" (
    echo.
    echo Descargando audio en MP3, espera...
    yt-dlp -x --audio-format mp3 --audio-quality 0 -o "%%(title)s [%%(id)s].%%(ext)s" "%URL%"
) else (
    echo Opcion no valida. Debes elegir 1 para MP4 o 2 para MP3.
    pause
    exit /b 1
)

echo.
if errorlevel 1 (
    echo Algo no ha salido bien D:.
) else (
    echo Descarga completada :D.
)
pause
