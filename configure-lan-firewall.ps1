$ErrorActionPreference = 'Stop'

$ruleName = 'MediaMTX Frigate LAN RTSP'
$program = Join-Path $PSScriptRoot 'mediamtx.exe'

if (-not (Test-Path $program)) {
    throw "MediaMTX is missing: $program"
}

Get-NetFirewallRule -DisplayName 'MediaMTX Frigate Tailscale RTSP' -ErrorAction SilentlyContinue |
    Remove-NetFirewallRule
Get-NetFirewallRule -DisplayName 'MediaMTX' -ErrorAction SilentlyContinue |
    Where-Object { $_.Direction -eq 'Inbound' -and $_.Action -eq 'Block' } |
    Remove-NetFirewallRule
Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue |
    Remove-NetFirewallRule

New-NetFirewallRule -DisplayName $ruleName `
    -Direction Inbound `
    -Action Allow `
    -Enabled True `
    -Profile Domain,Private,Public `
    -Program $program `
    -Protocol TCP `
    -LocalAddress '10.250.32.120' `
    -LocalPort 8554 `
    -RemoteAddress '10.250.32.64' | Out-Null

Get-NetFirewallRule -DisplayName $ruleName |
    Get-NetFirewallAddressFilter |
    Format-List LocalAddress,RemoteAddress