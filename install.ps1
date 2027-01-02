# locomo.skill-dev cross-host installer & updater (Windows PowerShell)
param(
    [switch]$Update,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillName = "locomo-skill-dev"
$WinHome = Join-Path $env:USERPROFILE ".locomo.agent"
$BridgePath = Join-Path $WinHome "mirror-bridge.json"
$SkillDest = Join-Path $WinHome "skills\library\$SkillName"

# Pull latest changes first when requested (non-fatal if offline or dirty tree)
if ($Update -and (Test-Path (Join-Path $RepoDir ".git")) -and -not $DryRun) {
    Write-Host "[locomo-skill-dev] Pulling latest changes..."
    try {
        & git -C $RepoDir pull --ff-only
        if ($LASTEXITCODE -ne 0) {
            Write-Host "[WARN] git pull skipped (offline or dirty tree)."
        }
    } catch {
        Write-Host "[WARN] git pull skipped: $($_.Exception.Message)"
    }
}

# Detect WSL2 SSoT (prefer mirror-bridge.json wsl_distro if present, else probe wsl -l -q)
$WslDistro = $null
$HasBridgeFile = Test-Path $BridgePath
if ($HasBridgeFile) {
    try {
        $bridgeData = Get-Content -Path $BridgePath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($bridgeData.wsl_distro) {
            $WslDistro = [string]$bridgeData.wsl_distro
        }
    } catch {
        Write-Host "[WARN] Could not parse existing mirror-bridge.json; falling back to wsl probe."
    }
}

$HasWslCmd = [bool](Get-Command wsl -ErrorAction SilentlyContinue)
if (-not $WslDistro -and $HasWslCmd) {
    $distros = (& wsl -l -q 2>$null) | ForEach-Object { ($_ -replace "`0", "").Trim() } | Where-Object { $_ -and $_ -notmatch "^docker-desktop" }
    if ($distros) { $WslDistro = $distros[0] }
}

$WslSyncSucceeded = $false
if ($WslDistro) {
    Write-Host "[locomo-skill-dev] Dual-Host detected (Windows + WSL2:$WslDistro) -> WSL2 is SSoT, Windows is Mirror Bridge."
    if ($HasWslCmd) {
        $repoPosix = ($RepoDir -replace "\\", "/")
        $wslRepoPath = $null
        try {
            $converted = (& wsl -d $WslDistro -- wslpath -u "$repoPosix" 2>$null)
            if ($LASTEXITCODE -eq 0 -and $converted) {
                $wslRepoPath = ([string]($converted | Select-Object -First 1)).Trim()
            }
        } catch {
            $wslRepoPath = $null
        }

        if ($wslRepoPath) {
            $wslArgs = if ($DryRun) { "--dry-run" } else { "" }
            $wslCmd = "LOCOMO_SKIP_WIN_MIRROR=1 bash '$wslRepoPath/install.sh' $wslArgs".Trim()
            if ($DryRun) {
                Write-Host "  [DRY-RUN] Sync WSL2 SSoT: wsl -d $WslDistro -- bash -lc `"$wslCmd`""
            } else {
                Write-Host "[locomo-skill-dev] Syncing WSL2 SSoT via $WslDistro..."
                & wsl -d $WslDistro -- bash -lc $wslCmd
                if ($LASTEXITCODE -eq 0) {
                    $WslSyncSucceeded = $true
                    Write-Host "  [SSOT-SYNC] WSL2 SSoT synced."
                } else {
                    Write-Host "[WARN] WSL2 SSoT sync exited with code $LASTEXITCODE."
                }
            }
        } else {
            Write-Host "[WARN] Could not resolve WSL path for '$RepoDir'; skipping WSL2 SSoT sync."
        }
    }

    # Never overwrite an existing mirror-bridge.json managed by locomo-agent-os
    if (-not $HasBridgeFile) {
        if ($DryRun) {
            Write-Host "  [DRY-RUN] Create minimal mirror-bridge.json -> $BridgePath"
        } else {
            New-Item -ItemType Directory -Force -Path $WinHome | Out-Null
            $stub = [ordered]@{
                mirror_type = "windows_host_bridge"
                ssot_host   = "wsl2"
                wsl_distro  = $WslDistro
                managed_by  = "locomo-skill-dev"
                updated_at  = (Get-Date).ToUniversalTime().ToString("o")
            } | ConvertTo-Json -Depth 3
            [System.IO.File]::WriteAllText($BridgePath, $stub + "`n", [System.Text.UTF8Encoding]::new($false))
            Write-Host "  [BRIDGE] Created minimal $BridgePath"
        }
    } else {
        Write-Host "  [BRIDGE] Preserved existing $BridgePath"
    }
} else {
    Write-Host "[locomo-skill-dev] Standalone Windows host detected."
}

# Install/mirror canonical package into %USERPROFILE%\.locomo.agent\skills\library\locomo-skill-dev
if ($DryRun) {
    Write-Host "  [DRY-RUN] Copy $RepoDir -> $SkillDest (excluding .git)"
} else {
    New-Item -ItemType Directory -Force -Path $SkillDest | Out-Null
    Copy-Item -Path (Join-Path $RepoDir "*") -Destination $SkillDest -Recurse -Force -Exclude ".git"
    Write-Host "  [INSTALLED] $SkillDest"
}

function Remove-SafePath {
    param([string]$TargetPath)
    if (-not (Test-Path $TargetPath)) { return }
    $item = Get-Item -LiteralPath $TargetPath -Force
    $isReparse = [bool]($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint)
    if ($isReparse) {
        cmd /c rmdir "`"$TargetPath`"" | Out-Null
        if (Test-Path $TargetPath) {
            $item.Delete()
        }
    } else {
        Remove-Item -LiteralPath $TargetPath -Recurse -Force
    }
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
    Remove-SafePath -TargetPath $dest
    try {
        cmd /c mklink /J "`"$dest`"" "`"$SkillDest`"" | Out-Null
        Write-Host "  [JUNCTION] $dest"
    } catch {
        Copy-Item -Path $SkillDest -Destination $dest -Recurse -Force
        Write-Host "  [COPY-FALLBACK] $dest"
    }
    # Verify junction accessibility; fallback to idempotent copy if blocked
    if (-not (Test-Path (Join-Path $dest "SKILL.md"))) {
        Remove-SafePath -TargetPath $dest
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

function Inject-LocomoAnchor {
    param([string]$FilePath)
    $parent = Split-Path -Parent $FilePath
    if (-not (Test-Path $parent)) { return }
    if ($DryRun) {
        Write-Host "  [DRY-RUN] Anchor -> $FilePath"
        return
    }
    $start = "<!-- LOCOMO:ANCHOR:START -->"
    $end = "<!-- LOCOMO:ANCHOR:END -->"
    $block = @(
        $start
        "## Locomo.Skill-Dev Global Anchor (v12.5)"
        '- Always follow skill `locomo-skill-dev` when a workspace contains `.locomo`.'
        '- Boot order: Gateway `http://127.0.0.1:8000/memory/cortex?project_code=<code>` (DEV `:8100`, separate tokens) -> fallback `~/.locomo.agent/docs/<code>/` -> sandbox fallback `.docs/.locomo/`.'
        '- Workspace contract: dot-prefixed folders only (`.locomo`, `.agents/`, `.docs/`, `.db-migrations/`, `.reports/`, `.scratch/`, `.locomo-cache/`).'
        '- On-demand commands (offline-first): `locomo help`, `locomo docs [topic]`, `locomo skills [query]`, `locomo bootcheck`.'
        $end
    ) -join "`n"

    $utf8NoBom = [System.Text.UTF8Encoding]::new($false)
    if (Test-Path $FilePath) {
        $content = [System.IO.File]::ReadAllText($FilePath, $utf8NoBom)
        $sIdx = $content.IndexOf($start)
        $eIdx = $content.IndexOf($end)
        if ($sIdx -ge 0 -and $eIdx -gt $sIdx) {
            $pre = $content.Substring(0, $sIdx).TrimEnd()
            $post = $content.Substring($eIdx + $end.Length).TrimStart()
            $parts = @($pre, $block, $post) | Where-Object { $_ -and $_.Length -gt 0 }
            $out = ($parts -join "`n`n") + "`n"
        } else {
            $trimmed = $content.TrimEnd()
            $out = if ($trimmed.Length -gt 0) { "$trimmed`n`n$block`n" } else { "$block`n" }
        }
    } else {
        $out = "$block`n"
    }
    [System.IO.File]::WriteAllText($FilePath, $out, $utf8NoBom)
    Write-Host "  [ANCHOR] $FilePath"
}

$AnchorFiles = @(
    (Join-Path $env:USERPROFILE ".gemini\GEMINI.md"),
    (Join-Path $env:USERPROFILE ".claude\CLAUDE.md"),
    (Join-Path $env:USERPROFILE ".codex\AGENTS.md"),
    (Join-Path $env:USERPROFILE ".config\opencode\AGENTS.md")
)
foreach ($af in $AnchorFiles) { Inject-LocomoAnchor -FilePath $af }

# Copy modular WikiSkills & trigger Gateway ingest on standalone Windows (Dual-Host already runs via WSL2 install.sh)
if (-not $DryRun -and -not $WslSyncSucceeded) {
    $modulesDir = Join-Path $RepoDir "modules"
    if (Test-Path $modulesDir) {
        Get-ChildItem -Path $modulesDir -Directory | ForEach-Object {
            $modDest = Join-Path $WinHome "skills\library\$($_.Name)"
            New-Item -ItemType Directory -Force -Path $modDest | Out-Null
            Copy-Item -Path (Join-Path $_.FullName "*") -Destination $modDest -Recurse -Force
        }
    }

    $gatewayOnline = $false
    try {
        $null = Invoke-RestMethod -Uri "http://127.0.0.1:8000/health" -Method Get -TimeoutSec 2
        $gatewayOnline = $true
    } catch {
        $gatewayOnline = $false
    }

    if ($gatewayOnline) {
        Write-Host "[locomo-skill-dev] Triggering WikiSkill ingest on http://127.0.0.1:8000/skills/ingest..."
        try {
            $body = '{"library_path":"/root/.locomo.agent/skills/library","force_reindex":false}'
            $null = Invoke-RestMethod -Uri "http://127.0.0.1:8000/skills/ingest" `
                -Method Post `
                -ContentType "application/json" `
                -Headers @{ "X-Agent-Name" = "locomo-skill-dev-installer" } `
                -Body $body `
                -TimeoutSec 60
        } catch {
            Write-Host "[WARN] Ingest returned error: $($_.Exception.Message)"
        }
    } else {
        Write-Host "[locomo-skill-dev] Gateway :8000 offline -> [DRIVERLESS MODE] ready."
    }
}

Write-Host "[locomo-skill-dev] Done. Commands: locomo help | locomo docs [topic] | locomo skills [query] | locomo bootcheck"
