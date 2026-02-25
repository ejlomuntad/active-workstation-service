<#
.SYNOPSIS
    Windows Stay-Awake Utility
.DESCRIPTION
    Simulates periodic activity to prevent system sleep and session timeout.
#>

$shell = New-Object -ComObject WScript.Shell
$host.UI.RawUI.WindowTitle = "System Productivity Service" # Stealthy Title

Clear-Host
Write-Host "========================================" -ForegroundColor Green
Write-Host "   Windows Stay-Awake Utility Active"    -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "Interval: 60 Seconds"
Write-Host "Signal: Virtual F15 Key"
Write-Host "Status: Running... (Press Ctrl+C to exit)"
Write-Host "----------------------------------------"

try {
    while($true) {
        $shell.SendKeys('{F15}')
        Start-Sleep -Seconds 60
    }
}
catch {
    Write-Host "Script stopped." -ForegroundColor Yellow
}