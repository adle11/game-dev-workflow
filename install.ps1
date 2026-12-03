<#
.SYNOPSIS
    Installs the game-dev-workflow skill into one or more coding agents.

.DESCRIPTION
    - Links skills/game-dev-workflow into each chosen agent's skills directory
      (a junction on Windows, so `git pull` updates every agent). Falls back to a
      copy if a link cannot be created; re-run the script after updates in that case.
    - Sets the user environment variable GAME_DEV_WORKFLOW_HOME to this repository.
    - Creates profile.md from the template if it does not exist, and records the
      chosen agents in it.
    Agents are discovered from adapters/<agent>/adapter.conf.

.EXAMPLE
    ./install.ps1                                  # asks which agents
    ./install.ps1 -Agents claude-code -WithExtras
    ./install.ps1 -Agents claude-code -DryRun
#>
[CmdletBinding()]
param(
    # Adapter folder names to install for. Default: ask.
    [string[]]$Agents,
    # Also install optional extras (e.g. commands) listed in the adapters.
    [switch]$WithExtras,
    # Show what would be done; change nothing.
    [switch]$DryRun,
    # Do not set GAME_DEV_WORKFLOW_HOME.
    [switch]$NoEnv,
    # Use this directory instead of the home directory (for testing).
    [string]$HomeDir = $HOME
)

$ErrorActionPreference = 'Stop'

$Root        = $PSScriptRoot
$SkillName   = 'game-dev-workflow'
$SkillSrc    = Join-Path $Root "skills/$SkillName"
$AdaptersDir = Join-Path $Root 'adapters'
$Marker      = '.game-dev-workflow-copy'
$OnWindows   = [Environment]::OSVersion.Platform -eq 'Win32NT'
$OsKey       = if ($OnWindows) { 'WINDOWS' } elseif ($IsMacOS) { 'MACOS' } else { 'LINUX' }

function Invoke-Step([string]$Description, [scriptblock]$Action) {
    if ($DryRun) { Write-Host "[dry-run] $Description" }
    else { Write-Host $Description; & $Action }
}

function Read-AdapterConf([string]$Path) {
    $conf = @{ EXTRA = @() }
    foreach ($line in Get-Content -LiteralPath $Path) {
        $t = $line.Trim()
        if ($t -eq '' -or $t.StartsWith('#')) { continue }
        $i = $t.IndexOf('=')
        if ($i -lt 1) { continue }
        $key   = $t.Substring(0, $i).Trim()
        $value = $t.Substring($i + 1).Trim().Trim('"')
        if ($key -eq 'EXTRA') { $conf.EXTRA += $value } else { $conf[$key] = $value }
    }
    $conf
}

function Expand-HomePath([string]$Path) {
    if ($Path -eq '~') { return $HomeDir }
    if ($Path.StartsWith('~/') -or $Path.StartsWith('~\')) {
        return Join-Path $HomeDir $Path.Substring(2)
    }
    $Path
}

function Get-FullPath([string]$Path) {
    [IO.Path]::GetFullPath($Path).TrimEnd('\', '/')
}

function Install-SkillDir([string]$Src, [string]$Dst) {
    if (Test-Path -LiteralPath $Dst) {
        $item = Get-Item -LiteralPath $Dst -Force
        if ($item.LinkType) {
            $target = @($item.Target)[0]
            if ($target -and ((Get-FullPath $target) -ieq (Get-FullPath $Src))) {
                Write-Host "  already linked: $Dst"
                return
            }
            Write-Warning "SKIPPED: $Dst is a link to '$target', not to this repository. Remove it and re-run."
            return
        }
        if (Test-Path -LiteralPath (Join-Path $Dst $Marker)) {
            Invoke-Step "  removing previous copy: $Dst" { Remove-Item -LiteralPath $Dst -Recurse -Force }.GetNewClosure()
        }
        else {
            Write-Warning "SKIPPED: $Dst exists and was not installed by this script. Move it away and re-run."
            return
        }
    }
    $parent = Split-Path -Parent $Dst
    if (-not (Test-Path -LiteralPath $parent)) {
        Invoke-Step "  creating $parent" { New-Item -ItemType Directory -Path $parent -Force | Out-Null }.GetNewClosure()
    }
    if ($DryRun) { Write-Host "[dry-run]   link $Dst -> $Src"; return }

    $type = if ($OnWindows) { 'Junction' } else { 'SymbolicLink' }
    try {
        New-Item -ItemType $type -Path $Dst -Target $Src -ErrorAction Stop | Out-Null
        Write-Host "  linked ($($type.ToLower())): $Dst -> $Src"
    }
    catch {
        Copy-Item -LiteralPath $Src -Destination $Dst -Recurse
        New-Item -ItemType File -Path (Join-Path $Dst $Marker) | Out-Null
        Write-Warning "Could not create a link ($($_.Exception.Message)); copied instead. Re-run this script after every update."
    }
}

function Install-Extra([string]$AdapterDir, [string]$Spec) {
    $parts = $Spec -split '\s*->\s*', 2
    if ($parts.Count -ne 2) { Write-Warning "Ignoring malformed EXTRA: $Spec"; return }
    $src = Join-Path $AdapterDir $parts[0]
    $dst = Expand-HomePath $parts[1]
    if (-not (Test-Path -LiteralPath $src)) { Write-Warning "EXTRA source missing: $src"; return }
    if (Test-Path -LiteralPath $dst) {
        if ((Get-FileHash -LiteralPath $src).Hash -eq (Get-FileHash -LiteralPath $dst).Hash) {
            Write-Host "  extra up to date: $dst"
        }
        else {
            Write-Warning "SKIPPED: $dst differs from $($parts[0]); delete it to reinstall."
        }
        return
    }
    Invoke-Step "  copying extra: $dst" {
        New-Item -ItemType Directory -Path (Split-Path -Parent $dst) -Force | Out-Null
        Copy-Item -LiteralPath $src -Destination $dst
    }.GetNewClosure()
}

# --- Discover adapters -------------------------------------------------------

$available = [ordered]@{}
foreach ($dir in Get-ChildItem -LiteralPath $AdaptersDir -Directory) {
    $confPath = Join-Path $dir.FullName 'adapter.conf'
    if (Test-Path -LiteralPath $confPath) { $available[$dir.Name] = Read-AdapterConf $confPath }
}
if ($available.Count -eq 0) { throw "No adapters found in $AdaptersDir." }

# --- Choose agents -----------------------------------------------------------

$selected = @($Agents | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
if ($selected.Count -eq 0) {
    Write-Host 'Agents with an adapter:'
    $names = @($available.Keys)
    for ($i = 0; $i -lt $names.Count; $i++) {
        Write-Host ("  {0}) {1} ({2})" -f ($i + 1), $names[$i], $available[$names[$i]].NAME)
    }
    $answer = Read-Host "Install for which agents? Numbers or names, comma-separated, or 'all'"
    if ($answer.Trim() -eq 'all') { $selected = $names }
    else {
        $selected = @($answer -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ } | ForEach-Object {
            if ($_ -match '^\d+$' -and [int]$_ -ge 1 -and [int]$_ -le $names.Count) { $names[[int]$_ - 1] } else { $_ }
        })
    }
}
foreach ($name in $selected) {
    if (-not $available.Contains($name)) {
        throw "Unknown agent '$name'. Available: $(@($available.Keys) -join ', ')"
    }
}
if ($selected.Count -eq 0) { throw 'No agents selected.' }

# --- Install -----------------------------------------------------------------

Write-Host "Framework: $Root"
foreach ($name in $selected) {
    $conf = $available[$name]
    Write-Host "`n$($conf.NAME) ($name)"
    $skillsDir = $conf["SKILLS_DIR_$OsKey"]
    if (-not $skillsDir) { $skillsDir = $conf.SKILLS_DIR }
    if (-not $skillsDir) { Write-Warning "No SKILLS_DIR in adapter '$name': nothing to link (AGENTS.md points agents to SKILL.md)." }
    else { Install-SkillDir $SkillSrc (Join-Path (Expand-HomePath $skillsDir) $SkillName) }

    if ($WithExtras) {
        foreach ($extra in $conf.EXTRA) { Install-Extra (Join-Path $AdaptersDir $name) $extra }
    }
    elseif ($conf.EXTRA.Count -gt 0) {
        Write-Host "  $($conf.EXTRA.Count) optional extra(s) available; re-run with -WithExtras to install."
    }
}

# --- Environment variable ----------------------------------------------------

Write-Host ''
if ($NoEnv) {
    Write-Host 'Skipping GAME_DEV_WORKFLOW_HOME (-NoEnv).'
}
elseif ($OnWindows) {
    $current = [Environment]::GetEnvironmentVariable('GAME_DEV_WORKFLOW_HOME', 'User')
    if ($current -eq $Root) { Write-Host "GAME_DEV_WORKFLOW_HOME already set to $Root" }
    else {
        Invoke-Step "Setting user environment variable GAME_DEV_WORKFLOW_HOME = $Root" {
            [Environment]::SetEnvironmentVariable('GAME_DEV_WORKFLOW_HOME', $Root, 'User')
        }.GetNewClosure()
    }
    if (-not $DryRun) { $env:GAME_DEV_WORKFLOW_HOME = $Root }
}
else {
    Write-Warning 'On macOS and Linux, run install.sh to set GAME_DEV_WORKFLOW_HOME in your shell profile.'
}

# --- Profile -----------------------------------------------------------------

$profilePath  = Join-Path $Root 'profile.md'
$templatePath = Join-Path $SkillSrc 'assets/templates/profile.md'
if (-not (Test-Path -LiteralPath $profilePath)) {
    Invoke-Step 'Creating profile.md from the template (edit it by hand afterwards)' {
        Copy-Item -LiteralPath $templatePath -Destination $profilePath
    }.GetNewClosure()
}
$readFrom = if (Test-Path -LiteralPath $profilePath) { $profilePath } else { $templatePath }
$lines = @(Get-Content -LiteralPath $readFrom)
$idx = -1
for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i] -match '^- Agents:') { $idx = $i; break } }
if ($idx -lt 0) {
    Write-Warning "No '- Agents:' line in profile.md; add the agents by hand: $($selected -join ', ')"
}
else {
    $existing = @(($lines[$idx] -replace '^- Agents:\s*', '') -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
    $merged = @($existing)
    foreach ($name in $selected) { if ($merged -notcontains $name) { $merged += $name } }
    $newLine = '- Agents: ' + ($merged -join ', ')
    if ($newLine -eq $lines[$idx]) { Write-Host "Profile already lists: $($merged -join ', ')" }
    else {
        $lines[$idx] = $newLine
        Invoke-Step "Recording agents in profile.md: $($merged -join ', ')" {
            [IO.File]::WriteAllLines($profilePath, [string[]]$lines, (New-Object Text.UTF8Encoding $false))
        }.GetNewClosure()
    }
}

# --- Done --------------------------------------------------------------------

Write-Host ''
if ($DryRun) { Write-Host 'Dry run: nothing was changed.' }
else {
    Write-Host 'Done. Next steps:'
    Write-Host '  1. Restart terminals and editors so they see GAME_DEV_WORKFLOW_HOME.'
    Write-Host '  2. Review profile.md.'
    Write-Host "  3. In your agent, say: 'Start a new game using the game-dev-workflow skill.'"
}
