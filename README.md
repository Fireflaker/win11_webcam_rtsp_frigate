# Windows Webcam LAN RTSP

## Purpose

Publishes the Windows built-in camera for Frigate through the local LAN.

Stream URL:

```text
rtsp://10.250.32.120:8554/windows_webcam
```

## Components

- `mediamtx.exe`: RTSP server.
- `mediamtx.yml`: local-LAN MediaMTX configuration.
- `start-windows-webcam-tailscale.cmd`: starts MediaMTX and the FFmpeg camera publisher.
- `install-startup-task.ps1`: registers the logon startup task.
- `configure-lan-firewall.ps1`: creates the restricted TrueNAS LAN firewall rule. Run it once from elevated PowerShell.

## Automatic Startup

Task Scheduler runs `CoRoot-WindowsWebcamRTSP` when `zwu` logs in. An interactive logon trigger is required because Windows webcams are not available to Session 0 services during raw boot.

## Frigate Camera Values

```text
Camera Name: windows_webcam
Host/IP:     10.250.32.120
Username:    blank
Password:    blank
Brand:       Other
Stream URL:  rtsp://10.250.32.120:8554/windows_webcam
```

Use `detect` and `record` roles only. This source has no audio stream.

## Network Controls

- Windows Firewall allows only `mediamtx.exe` on TCP port `8554` from TrueNAS LAN address `10.250.32.64`. Run `configure-lan-firewall.ps1` from elevated PowerShell to apply this rule.
- MediaMTX accepts local publishing and restricts stream reads to TrueNAS LAN address `10.250.32.64`.