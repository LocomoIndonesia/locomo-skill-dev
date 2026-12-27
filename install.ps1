# locomo.skill-dev cross-host installer & updater (Windows PowerShell)
param(
    [switch]$Update,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillName = "locomo-skill-dev"

# Detect WSL2 SSoT when available
$WslDistro = $null
if (Get-Command wsl -ErrorAction SilentlyContinue) {
    $distros = (& wsl -l -q 2>$null) | ForEach-Object { ($_ -replace "`0", "").Trim() } | Where-Object { $_ -and $_ -notmatch "^docker-desktop" }
    if ($distros) { $WslDistro = $distros[0] }
}

if ($WslDistro) {
    Write-Host "[locomo-skill-dev] Dual-Host detected (Windows + WSL2:$WslDistro) -> WSL2 is SSoT, Windows is Mirror Bridge."
} else {
    Write-Host "[locomo-skill-dev] Standalone Windows host detected."
}

$WinHome = Join-Path $env:USERPROFILE ".locomo.agent"
$SkillDest = Join-Path $WinHome "skills\$SkillName"

if ($Update -and (Test-Path (Join-Path $RepoDir ".git")) -and -not $DryRun) {
    git -C $RepoDir pull --ff-only
}

if (-not $DryRun) {
    New-Item -ItemType Directory -Force -Path $SkillDest | Out-Null
    Copy-Item -Path (Join-Path $RepoDir "*") -Destination $SkillDest -Recurse -Force -Exclude ".git"
}

function Link-Or-CopySkill {
    param([string]$TargetRoot)
    $parent = Split-Path -Parent $TargetRoot
    if (-not (Test-Path $parent)) { return }
    $dest = Join-Path $TargetRoot $SkillName
    if ($DryRun) {
        Write-Host "  [DRY-RUN] Link/Copy $dest -> $SkillDest"
        return
    }
    New-Item -ItemType Directory -Force -Path $TargetRoot | Out-Null
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    try {
        cmd /c mklink /J "`"$dest`"" "`"$SkillDest`"" | Out-Null
        Write-Host "  [JUNCTION] $dest"
    } catch {
        Copy-Item -Path $SkillDest -Destination $dest -Recurse -Force
        Write-Host "  [COPY-FALLBACK] $dest"
    }
    # Verify junction accessibility; fallback to idempotent copy if blocked
    if (-not (Test-Path (Join-Path $dest "SKILL.md"))) {
        if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
        Copy-Item -Path $SkillDest -Destination $dest -Recurse -Force
        Write-Host "  [COPY-FALLBACK] $dest"
    }
}

$Targets = @(
    (Join-Path $env:USERPROFILE ".agents\skills"),
    (Join-Path $env:USERPROFILE ".claude\skills"),
    (Join-Path $env:USERPROFILE ".cursor\skills"),
    (Join-Path $env:USERPROFILE ".codex\skills"),
    (Join-Path $env:USERPROFILE ".gemini\config\skills"),
    (Join-Path $env:USERPROFILE ".config\opencode\skills")
)
foreach ($t in $Targets) { Link-Or-CopySkill -TargetRoot $t }

Write-Host "[locomo-skill-dev] Done. Commands: locomo help | locomo docs [topic] | locomo skills [query] | locomo bootcheck"
