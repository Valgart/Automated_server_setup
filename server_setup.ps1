# 1. WinGet installieren (falls nicht vorhanden)
# Wir laden das Bundle von GitHub direkt herunter und installieren es
$ProgressPreference = 'SilentlyContinue'
$url = "https://github.com/microsoft/winget-cli/releases/latest/download/Microsoft.DesktopAppInstaller_8wekyb3d8bbwe.msixbundle"
$output = "$env:TEMP\winget.msixbundle"
Invoke-WebRequest -Uri $url -OutFile $output
Add-AppxPackage -Path $output

# Kurze Wartezeit für die Registrierung des Befehls
Start-Sleep -Seconds 5

# 2. Programme installieren
winget install --id 7zip.7zip --silent --accept-source-agreements --accept-package-agreements
winget install --id Mozilla.Firefox --silent --accept-source-agreements --accept-package-agreements
winget install --id Famatech.AdvancedIPScanner --silent --accept-source-agreements --accept-package-agreements

# 3. Server umbenennen
$newName = Read-Host "Bitte geben Sie den neuen Hostnamen für diesen Server ein"
if ($newName) {
    Rename-Computer -NewName $newName -Force
    Write-Host "Der Server wurde umbenannt in $newName."
} else {
    Write-Host "Kein Name eingegeben. Der Server behält seinen aktuellen Namen."
}

# 4. Neustart
$choice = Read-Host "Soll der Server jetzt neu gestartet werden? (j/n)"
if ($choice -eq 'j') {
    Restart-Computer -Force
}
