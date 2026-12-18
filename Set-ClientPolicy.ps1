
# CyberOps Decentralized Policy Framework
# Set-ClientPolicy.ps1

Write-Host "Starting CyberOps Client Policy..." -ForegroundColor Green

# 1. Create LabAdmin Account
$username = "LabAdmin"

$user = Get-LocalUser -Name $username -ErrorAction SilentlyContinue

if (-not $user) {
    $password = ConvertTo-SecureString "LabAdmin@12345!" -AsPlainText -Force

    New-LocalUser -Name $username `
        -Password $password `
        -FullName "CyberOps Lab Administrator" `
        -Description "Created by CyberOps Policy Framework"

    Write-Host "LabAdmin account created." -ForegroundColor Green
}
else {
    Write-Host "LabAdmin account already exists." -ForegroundColor Yellow
}

# 2. Add LabAdmin to Administrators Group
Add-LocalGroupMember -Group "Administrators" `
    -Member $username -ErrorAction SilentlyContinue

Write-Host "LabAdmin group assignment checked." -ForegroundColor Green

# 3. Download Corporate Wallpaper
$wallpaperURL = "https://raw.githubusercontent.com/github/explore/main/topics/powershell/powershell.png"

$wallpaperPath = "$env:PUBLIC\Pictures\CyberOps-Wallpaper.png"

New-Item -ItemType Directory `
    -Path "$env:PUBLIC\Pictures" -Force | Out-Null

Invoke-WebRequest -Uri $wallpaperURL `
    -OutFile $wallpaperPath

# 4. Apply Wallpaper
Set-ItemProperty `
    -Path "HKCU:\Control Panel\Desktop" `
    -Name Wallpaper `
    -Value $wallpaperPath

rundll32.exe user32.dll,UpdatePerUserSystemParameters

Write-Host "Wallpaper policy applied." -ForegroundColor Green

# 5. Account Policy Information
Write-Host "Current local account policy:" -ForegroundColor Cyan

# Policy Version 2 Update
Write-Host "CyberOps Policy Version 2 Applied Successfully!" -ForegroundColor Cyan
net accounts

Write-Host "CyberOps Client Policy Completed!" -ForegroundColor Green
