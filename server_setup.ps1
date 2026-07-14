# 1. Chocolatey installieren (falls nicht vorhanden)
if (!(Get-Command choco -ErrorAction SilentlyContinue)) {
    Write-Host "Installiere Chocolatey..."
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    
    # Pfad für die aktuelle Sitzung aktualisieren
    $env:Path += ";$env:ProgramData\chocolatey\bin"
}

# 2. Programme installieren
# --yes bestätigt alle Rückfragen automatisch
Write-Host "Installiere Software..."
choco install 7zip.install --yes
choco install firefox --yes
choco install advanced-ip-scanner --yes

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
