# Installs the Claude quality-standards files into the user-level
# Claude directory (%USERPROFILE%\.claude) and appends the Reasoning
# Standards section to each existing wcwr agent file.
#
# Safe to run repeatedly: existing files are backed up before being
# replaced, and agent sections are only appended once.

$ErrorActionPreference = 'Stop'

$src  = $PSScriptRoot
$dest = Join-Path $env:USERPROFILE '.claude'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

Write-Host "Installing Claude quality standards from $src to $dest"

New-Item -ItemType Directory -Force -Path $dest, (Join-Path $dest 'skills'), (Join-Path $dest 'agents') | Out-Null

# 1. Master CLAUDE.md (back up any existing one first)
$masterDest = Join-Path $dest 'CLAUDE.md'
if (Test-Path $masterDest) {
    Copy-Item $masterDest "$masterDest.$stamp.bak"
    Write-Host "  Backed up existing CLAUDE.md to CLAUDE.md.$stamp.bak"
}
Copy-Item (Join-Path $src 'CLAUDE.md') $masterDest -Force
Write-Host "  Installed CLAUDE.md"

# 2. Skill files
Get-ChildItem (Join-Path $src 'skills') -Filter '*.md' | ForEach-Object {
    $skillDest = Join-Path (Join-Path $dest 'skills') $_.Name
    if (Test-Path $skillDest) { Copy-Item $skillDest "$skillDest.$stamp.bak" }
    Copy-Item $_.FullName $skillDest -Force
    Write-Host "  Installed skills\$($_.Name)"
}

# 3. Append Reasoning Standards to each existing agent file, once
Get-ChildItem (Join-Path $src 'agents') -Filter '*.reasoning-standards.md' | ForEach-Object {
    $agentName = $_.Name -replace '\.reasoning-standards\.md$', '.md'
    $agentPath = Join-Path (Join-Path $dest 'agents') $agentName

    if (-not (Test-Path $agentPath)) {
        Write-Warning "  Agent file not found, skipped: agents\$agentName (create the agent first, then rerun this script)"
        return
    }

    $agentText = Get-Content $agentPath -Raw
    if ($agentText -match '## Reasoning Standards') {
        Write-Host "  agents\$agentName already has a Reasoning Standards section, skipped"
        return
    }

    Copy-Item $agentPath "$agentPath.$stamp.bak"
    # Strip the leading HTML paste-instruction comment from the snippet
    $section = Get-Content $_.FullName -Raw
    $section = [regex]::Replace($section, '(?s)^\s*<!--.*?-->\s*', '')
    Add-Content -Path $agentPath -Value "`r`n$section"
    Write-Host "  Appended Reasoning Standards to agents\$agentName"
}

Write-Host ''
Write-Host 'Done. New Claude sessions will pick these up automatically.'
