<#
.SYNOPSIS
    Checks that the skill stays agent-neutral and impersonal, and follows the Agent
    Skills basics. Exit code 0 = clean, 1 = findings.

.DESCRIPTION
    Scans skills/game-dev-workflow for:
      - agent product names and agent-specific file names
      - agent tool names (in backticks, or "<Name> tool")
      - absolute paths
      - personal terms: git user.name / user.email, plus tests/personal-terms.txt
        (one term per line, gitignored)
    and checks SKILL.md: name matches the folder, description 1-1024 characters,
    at most 150 lines, and every referenced references/ or assets/ file exists.

    To allow a legitimate match (e.g. "mouse cursor"), put "portability-ignore" on
    the same line, e.g. in an HTML comment.
#>
$ErrorActionPreference = 'Stop'

$Root      = Split-Path -Parent $PSScriptRoot
$SkillName = 'game-dev-workflow'
$SkillDir  = Join-Path $Root "skills/$SkillName"
$script:Fail = $false

$files = Get-ChildItem -LiteralPath $SkillDir -Recurse -File

function Test-Pattern([string]$Label, [string]$Pattern, [switch]$CaseSensitive, [switch]$Simple) {
    $params = @{ Pattern = $Pattern; CaseSensitive = [bool]$CaseSensitive; SimpleMatch = [bool]$Simple }
    $hits = @($files | Select-String @params | Where-Object { $_.Line -notmatch 'portability-ignore' })
    if ($hits.Count -gt 0) {
        Write-Host "[$Label]"
        foreach ($h in $hits) {
            $rel = $h.Path.Substring($Root.Length + 1) -replace '\\', '/'
            Write-Host "  ${rel}:$($h.LineNumber):$($h.Line.Trim())"
        }
        $script:Fail = $true
    }
}

# --- Content checks ----------------------------------------------------------

Test-Pattern 'agent product name' '\b(claude|codex|gemini|copilot|windsurf|chatgpt|openai|anthropic|aider|cline)\b'
Test-Pattern 'agent product name' '\bCursor\b' -CaseSensitive
Test-Pattern 'agent-specific file' 'CLAUDE\.md|GEMINI\.md|\.cursorrules|copilot-instructions\.md|\.windsurfrules'
Test-Pattern 'agent tool name' '`(Bash|Read|Write|Edit|MultiEdit|Grep|Glob|WebFetch|WebSearch|TodoWrite|NotebookEdit|apply_patch)`|\b(Bash|Read|Write|Edit|Grep|Glob|WebFetch|WebSearch|TodoWrite) tool\b' -CaseSensitive
Test-Pattern 'absolute path' '(^|[^A-Za-z])[A-Za-z]:[\\/]|/Users/|/home/' -CaseSensitive

# Personal terms
$terms = @()
foreach ($key in 'user.name', 'user.email') {
    $v = git -C $Root config $key 2>$null
    if ($v) { $terms += $v }
}
$termsFile = Join-Path $Root 'tests/personal-terms.txt'
if (Test-Path -LiteralPath $termsFile) {
    $terms += Get-Content -LiteralPath $termsFile | Where-Object { $_ -notmatch '^\s*#' }
}
foreach ($term in $terms) {
    $t = "$term".Trim()
    if ($t.Length -ge 3) { Test-Pattern "personal term: $t" $t -Simple }
}

# --- SKILL.md checks ---------------------------------------------------------

$skillMd = Join-Path $SkillDir 'SKILL.md'
if (-not (Test-Path -LiteralPath $skillMd)) {
    Write-Host '[skill] SKILL.md missing'
    $script:Fail = $true
}
else {
    $lines = @(Get-Content -LiteralPath $skillMd)
    $front = @()
    if ($lines.Count -gt 0 -and $lines[0] -eq '---') {
        for ($i = 1; $i -lt $lines.Count -and $lines[$i] -ne '---'; $i++) { $front += $lines[$i] }
    }
    $name = ($front | Where-Object { $_ -match '^name:' } | Select-Object -First 1) -replace '^name:\s*', ''
    $desc = ($front | Where-Object { $_ -match '^description:' } | Select-Object -First 1) -replace '^description:\s*', ''
    if ($name -ne $SkillName) {
        Write-Host "[skill] frontmatter name '$name' does not match folder '$SkillName'"; $script:Fail = $true
    }
    if (-not $desc -or $desc.Length -gt 1024) {
        Write-Host "[skill] description must be 1-1024 characters (is $($desc.Length))"; $script:Fail = $true
    }
    if ($lines.Count -gt 150) {
        Write-Host "[skill] SKILL.md has $($lines.Count) lines (limit 150)"; $script:Fail = $true
    }
}

# Referenced files exist
$refs = $files | Select-String -Pattern '(references|assets/templates)/[A-Za-z0-9._-]+\.md' -AllMatches |
    ForEach-Object { $_.Matches } | ForEach-Object { $_.Value } | Sort-Object -Unique
$missing = @($refs | Where-Object { -not (Test-Path -LiteralPath (Join-Path $SkillDir $_)) })
if ($missing.Count -gt 0) {
    Write-Host '[skill] referenced files missing:'
    $missing | ForEach-Object { Write-Host "  $_" }
    $script:Fail = $true
}

# --- Result ------------------------------------------------------------------

if ($script:Fail) { Write-Host ''; Write-Host 'Portability check FAILED.'; exit 1 }
Write-Host 'Portability check passed.'
exit 0
