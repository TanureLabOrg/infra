$ErrorActionPreference = "Stop"

function Add-Result {
  param(
    [string]$Name,
    [bool]$Passed,
    [string]$Detail
  )

  $script:Results += [PSCustomObject]@{
    Check  = $Name
    Passed = $Passed
    Detail = $Detail
  }
}

function Test-FileExists {
  param([string]$Path)
  return (Test-Path -Path $Path -PathType Leaf)
}

function Test-TextContains {
  param(
    [string]$Path,
    [string]$Pattern
  )

  if (-not (Test-FileExists $Path)) { return $false }
  $content = Get-Content -Path $Path -Raw
  return ($content -match $Pattern)
}

$Results = @()
$root = Resolve-Path (Join-Path $PSScriptRoot "..")

Write-Host "Running local customization validation..." -ForegroundColor Cyan
Write-Host "Repo root: $root"

$requiredFiles = @(
  ".github/copilot-instructions.md",
  ".github/instructions/spec-kit.instructions.md",
  ".github/instructions/issues-first.instructions.md",
  ".github/instructions/mode-switch.instructions.md",
  ".github/agents/repo-planning-delegate.agent.md",
  ".github/skills/repo-local-overrides/SKILL.md",
  ".github/CUSTOMIZATION_PACK_COMPATIBILITY.md",
  ".github/prompts/repo-plan.prompt.md",
  ".vscode/mcp.json",
  "config/workflow-mode.yml"
)

foreach ($file in $requiredFiles) {
  $full = Join-Path $root $file
  Add-Result -Name "Required file exists: $file" -Passed (Test-FileExists $full) -Detail $full
}

$copilotPath = Join-Path $root ".github/copilot-instructions.md"
Add-Result -Name "Fallback guardrail documented" -Passed (Test-TextContains -Path $copilotPath -Pattern "cross-repository mutations require topology confirmation") -Detail $copilotPath
Add-Result -Name "Hybrid model documented" -Passed (Test-TextContains -Path $copilotPath -Pattern "Execution model is hybrid") -Detail $copilotPath

$agentPath = Join-Path $root ".github/agents/repo-planning-delegate.agent.md"
Add-Result -Name "Repo agent has description" -Passed (Test-TextContains -Path $agentPath -Pattern "(?m)^description:\s*") -Detail $agentPath

$skillPath = Join-Path $root ".github/skills/repo-local-overrides/SKILL.md"
Add-Result -Name "Repo skill has trigger terms" -Passed (Test-TextContains -Path $skillPath -Pattern "Trigger terms:") -Detail $skillPath

$failed = $Results | Where-Object { -not $_.Passed }
$passed = $Results | Where-Object { $_.Passed }

Write-Host ""
Write-Host "Validation Summary" -ForegroundColor Cyan
Write-Host "Passed: $($passed.Count)"
Write-Host "Failed: $($failed.Count)"

if ($failed.Count -gt 0) {
  Write-Host ""
  Write-Host "Failed checks:" -ForegroundColor Red
  $failed | ForEach-Object {
    Write-Host "- $($_.Check) [$($_.Detail)]" -ForegroundColor Red
  }
  exit 1
}

Write-Host "All local customization checks passed." -ForegroundColor Green
exit 0
