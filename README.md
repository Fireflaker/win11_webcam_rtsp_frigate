# Windows Webcam Tailscale RTSP

## Purpose

Publishes the Windows built-in camera for Frigate through Tailscale.

Stream URL:

```text
rtsp://100.79.102.77:8554/windows_webcam
```

## Components

- `mediamtx.exe`: RTSP server.
- `mediamtx.yml`: Tailscale-only MediaMTX configuration.
- `start-windows-webcam-tailscale.cmd`: starts MediaMTX and the FFmpeg camera publisher.
- `install-startup-task.ps1`: registers the logon startup task.

## Automatic Startup

Task Scheduler runs `CoRoot-WindowsWebcamRTSP` when `zwu` logs in. An interactive logon trigger is required because Windows webcams are not available to Session 0 services during raw boot.

## Frigate Camera Values

```text
Camera Name: windows_webcam
Host/IP:     100.79.102.77
Username:    blank
Password:    blank
Brand:       Other
Stream URL:  rtsp://100.79.102.77:8554/windows_webcam
```

Use `detect` and `record` roles only. This source has no audio stream.

## Network Controls

- Tailscale Shields Up is disabled on this Windows host so Tailnet connections can reach the service.
- Windows Firewall allows only `mediamtx.exe` on TCP port `8554` from the Tailscale range `100.64.0.0/10`.
- MediaMTX accepts local publishing and restricts stream reads to TrueNAS Tailscale address `100.73.40.119`.