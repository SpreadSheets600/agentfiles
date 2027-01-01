<#
Sets up my agents on Windows: tools, skills, plugins, and the shared AGENTS.md.
Safe to re-run: it installs only what is missing.

  powershell -ExecutionPolicy Bypass -File ~\.agents\setup.ps1 -Check   # report only
  powershell -ExecutionPolicy Bypass -File ~\.agents\setup.ps1          # install
#>
param([switch]$Check)

$ErrorActionPreference = 'Stop'
$agents = $PSScriptRoot
$userHome = Split-Path $agents
$missing = 0
$failed = @()

# command => winget package
$tools = [ordered]@{
    git    = 'Git.Git'
    gh     = 'GitHub.cli'
    npx    = 'OpenJS.NodeJS.LTS'
    bun    = 'Oven-sh.Bun'
    uv     = 'astral-sh.uv'
    rg     = 'BurntSushi.ripgrep.MSVC'
    claude = 'Anthropic.ClaudeCode'
}

# source => skills. Installed for Claude Code and Codex.
$skills = [ordered]@{
    'emilkowalski/skills'         = 'animate-expo', 'animation-vocabulary', 'apple-design', 'ask-emil', 'ask-sonner', 'break-ui', 'choreograph', 'emil-design-eng', 'fix-layout-shift', 'gestures', 'improve-animations', 'learn-taste', 'mobile-native', 'pick-ui-library', 'prototype', 'ui-research'
    'https://design.how'          = 'build-design-system', 'component-docs', 'design-system-boss', 'make-font', 'make-logo', 'make-motion', 'migrate-design-system', 'token-mapping', 'ui-review'
    'jakubkrehel/skills'          = 'better-typography', 'better-writing'
    'Leonxlnx/taste-skill'        = 'design-taste-frontend', 'taste-copywriting'
    'ibelick/skills'              = 'fixing-accessibility', 'fixing-motion-performance'
    'Dammyjay93/interface-design' = , 'interface-design'
    'Jakubantalik/transitions.dev' = , 'transitions-dev'
    'vercel-labs/skills'          = , 'find-skills'
    's1dashu/quiet-md'            = , 'quiet-md'
}

# Claude Code gets these two from plugins, so only Codex needs them as skills.
$codexSkills = [ordered]@{
    'mattpocock/skills' = , 'diagnosing-bugs'
    'heydamir/unslop'   = , 'unslop'
}

# plugin@marketplace => marketplace source
$claudePlugins = [ordered]@{
    'ponytail@ponytail'                         = 'DietrichGebert/ponytail'
    'unslop@heydamir'                           = 'heydamir/unslop'
    'frontend-design@claude-plugins-official'   = 'anthropics/claude-plugins-official'
    'mattpocock-skills@claude-plugins-official' = 'anthropics/claude-plugins-official'
    'pstack@cursor-plugins'                     = 'https://github.com/cursor/plugins.git'
}

function Test-Tool($name) { [bool](Get-Command $name -ErrorAction SilentlyContinue) }

function Test-InFile($path, $text) {
    (Test-Path $path) -and (Select-String -Path $path -SimpleMatch $text -Quiet)
}

function Install-Missing($label, [scriptblock]$install) {
    $script:missing++
    if ($Check) { Write-Host "  missing  $label" -ForegroundColor Yellow; return }
    Write-Host "  install  $label" -ForegroundColor Cyan
    $global:LASTEXITCODE = 0
    try { & $install | Out-Host } catch { Write-Host "  $_"; $global:LASTEXITCODE = 1 }
    if ($LASTEXITCODE -ne 0) { $script:failed += $label }
}

function Install-Skills($groups, [string[]]$targets, $folder) {
    foreach ($source in $groups.Keys) {
        $need = @($groups[$source] | Where-Object { -not (Test-Path "$folder\$_\SKILL.md") })
        if (-not $need) { continue }
        Install-Missing "$source ($($need -join ', '))" {
            npx -y skills@latest add $source --global --agent $targets --skill $need -y
        }
    }
}

Write-Host 'Tools'
foreach ($name in $tools.Keys) {
    if (Test-Tool $name) { continue }
    Install-Missing $name {
        winget install --id $tools[$name] -e --silent --accept-source-agreements --accept-package-agreements
    }
}
# Tools installed a moment ago are only on the saved PATH, not this window's.
$env:Path = $env:Path, [Environment]::GetEnvironmentVariable('Path', 'Machine'), [Environment]::GetEnvironmentVariable('Path', 'User') -join ';'

Write-Host 'Shared AGENTS.md'
foreach ($target in "$userHome\.claude\CLAUDE.md", "$userHome\.codex\AGENTS.md") {
    $exists = Test-Path $target
    if ($exists -and (Get-FileHash $target).Hash -eq (Get-FileHash "$agents\AGENTS.md").Hash) { continue }
    Install-Missing "copy to $target" {
        New-Item -ItemType Directory -Force (Split-Path $target), "$agents\backups" | Out-Null
        if ($exists) {
            $backup = '{0}.{1:yyyy-MM-dd-HHmmss}' -f (Split-Path $target -Leaf), (Get-Date)
            Copy-Item $target "$agents\backups\$backup"
        }
        Copy-Item "$agents\AGENTS.md" $target
    }
}

Write-Host 'Skills'
Install-Skills $skills @('claude-code', 'codex') "$userHome\.claude\skills"
Install-Skills $codexSkills @('codex') "$agents\skills"

Write-Host 'Claude Code plugins'
if (Test-Tool claude) {
    foreach ($plugin in $claudePlugins.Keys) {
        if (Test-InFile "$userHome\.claude\settings.json" "`"$plugin`"") { continue }
        Install-Missing $plugin {
            claude plugin marketplace add $claudePlugins[$plugin]
            claude plugin install $plugin
        }
    }
}

Write-Host 'Codex plugins'
if (-not (Test-Tool codex)) {
    Write-Host '  skipped: install Codex, then run this again'
} elseif (-not (Test-InFile "$userHome\.codex\config.toml" 'ponytail@ponytail')) {
    Install-Missing 'ponytail@ponytail' {
        codex plugin marketplace add DietrichGebert/ponytail
        codex plugin add ponytail@ponytail
    }
}

Write-Host ''
if ($failed) { Write-Host "Failed: $($failed -join '; ')" -ForegroundColor Red; exit 1 }
if ($missing -eq 0) { Write-Host 'Everything is in place.' -ForegroundColor Green; exit 0 }
if ($Check) { Write-Host "$missing missing. Run again without -Check to install."; exit 1 }
Write-Host 'Done. Start a new thread. In Codex, open /hooks once and trust the ponytail hooks.' -ForegroundColor Green
