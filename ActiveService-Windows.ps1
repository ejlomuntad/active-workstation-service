<#
MIT License

Copyright (c) 2026 Ellen Jane Lomuntad

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
#>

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