param(
    [string]$FilePath
)

# Notepad only exists on Windows
if ($env:OS -ne "Windows_NT") {
    Write-Error "This script only works on Windows."
    exit 1
}

try {
    if ($FilePath) {
        Start-Process -FilePath "notepad.exe" -ArgumentList "`"$FilePath`""
        Write-Output "Opened Notepad with: $FilePath"
    }
    else {
        Start-Process -FilePath "notepad.exe"
        Write-Output "Opened Notepad."
    }
}
catch {
    Write-Error "Failed to open Notepad: $_"
    exit 1
}
