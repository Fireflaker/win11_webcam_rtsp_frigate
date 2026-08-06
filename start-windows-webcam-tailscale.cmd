@echo off
setlocal

set "ROOT=%~dp0"
set "FFMPEG=C:\Users\zwu\scoop\apps\ffmpeg\current\bin\ffmpeg.exe"

if not exist "%ROOT%mediamtx.exe" (
    echo MediaMTX is missing: %ROOT%mediamtx.exe
    exit /b 1
)

if not exist "%FFMPEG%" (
    echo FFmpeg is missing: %FFMPEG%
    exit /b 1
)

start "MediaMTX" /b "%ROOT%mediamtx.exe" "%ROOT%mediamtx.yml"
timeout /t 2 /nobreak >nul

"%FFMPEG%" -hide_banner -loglevel warning -f dshow -thread_queue_size 512 -video_size 1280x720 -framerate 30 -i video="OV02C10" -vf fps=10 -an -c:v libx264 -preset veryfast -tune zerolatency -profile:v high -pix_fmt yuv420p -g 20 -b:v 2M -maxrate 2M -bufsize 4M -f rtsp -rtsp_transport tcp rtsp://10.250.32.120:8554/windows_webcam