# watch-domain skill installer — Windows PowerShell
$skillName = "watch-domain"
$sourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$targetDir = "$env:USERPROFILE\.claude\skills\$skillName"

Write-Host "Installing $skillName skill..." -ForegroundColor Cyan

# Create target directory
New-Item -ItemType Directory -Path $targetDir -Force | Out-Null

# Copy SKILL.md
Copy-Item -Path "$sourceDir\SKILL.md" -Destination "$targetDir\" -Force

# Copy reference folder (examples, dos/don'ts)
Copy-Item -Path "$sourceDir\reference" -Destination "$targetDir\" -Recurse -Force

Write-Host "✔ Skill installed to: $targetDir" -ForegroundColor Green
Write-Host ""
Write-Host "To use, start a prompt with: /$skillName" -ForegroundColor Yellow
