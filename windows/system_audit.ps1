Write-Host "=============================="
Write-Host "   SYSTEM AUDIT REPORT"
Write-Host "=============================="
Write-Host ""

# OS Information
Write-Host "[+] OS Information"
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, OSArchitecture
Write-Host ""

# Current User
Write-Host "[+] Current User"
whoami
Write-Host ""

# Logged-in Users
Write-Host "[+] Logged-in Users"
quser 2>$null
Write-Host ""

# Local Users
Write-Host "[+] Local Users"
Get-LocalUser | Select-Object Name, Enabled
Write-Host ""

# Open Ports
Write-Host "[+] Open Ports (Listening)"
Get-NetTCPConnection -State Listen | Select-Object LocalAddress, LocalPort
Write-Host ""

# Highlight Common Risky Ports
Write-Host "[+] Common Risky Ports (22, 80, 443, 3389)"
Get-NetTCPConnection -State Listen | Where-Object {
    $_.LocalPort -in 22,80,443,3389
} | Select-Object LocalAddress, LocalPort
Write-Host ""

# Administrators Group (sudo equivalent)
Write-Host "[+] Administrators Group Members"
Get-LocalGroupMember -Group "Administrators"
Write-Host ""

# Running Services
Write-Host "[+] Running Services"
Get-Service | Where-Object {$_.Status -eq "Running"} | Select-Object -First 15 Name, DisplayName
Write-Host "..."
Write-Host ""

# Disk Usage
Write-Host "[+] Disk Usage"
Get-PSDrive -PSProvider FileSystem
Write-Host ""

# Memory Usage
Write-Host "[+] Memory Usage"
Get-CimInstance Win32_OperatingSystem | Select-Object TotalVisibleMemorySize, FreePhysicalMemory
Write-Host ""

Write-Host "=============================="
Write-Host "   END OF REPORT"
Write-Host "=============================="
