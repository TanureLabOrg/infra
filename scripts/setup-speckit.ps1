#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Installs spec-kit CLI and the gh-issues extension for this repository.

.DESCRIPTION
    Sets up spec-kit tooling required for issues-first spec-driven workflow.
    Run once per machine during onboarding.

.PARAMETER ExtensionSource
    Source for the gh-issues extension.
    Options:
      - "release" (default): install from the published GitHub release zip
      - "local": install from a local path using --dev flag

.PARAMETER LocalExtensionPath
    Path to the local spec-kit-gh-issues folder when ExtensionSource is "local".

.PARAMETER PresetSource
    Source for the hackathon preset.
    Options:
      - "release" (default): install from the published preset URL
      - "local": install from a local path using --dev flag
      - "skip": do not install the preset

.PARAMETER LocalPresetPath
    Path to the local spec-kit-hackathon-preset folder when PresetSource is "local".

.EXAMPLE
    .\setup-speckit.ps1
    .\setup-speckit.ps1 -ExtensionSource local -LocalExtensionPath ..\spec-kit-gh-issues
    .\setup-speckit.ps1 -PresetSource local -LocalPresetPath ..\spec-kit-hackathon-preset
#>

param(
    [ValidateSet("release", "local")]
    [string]$ExtensionSource = "release",

    [string]$LocalExtensionPath = "",

    [ValidateSet("release", "local", "skip")]
    [string]$PresetSource = "release",

    [string]$LocalPresetPath = ""
)

$ErrorActionPreference = "Stop"

$GhIssuesReleaseUrl = "https://github.com/TanureLabOrg/spec-kit-gh-issues/releases/latest/download/gh-issues.zip"
$HackathonPresetReleaseUrl = "https://github.com/TanureLabOrg/spec-kit-hackathon-preset/releases/latest/download/hackathon-workshop-preset.zip"

function Test-CommandExists {
    param([string]$Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

Write-Host "`n=== spec-kit Setup ===" -ForegroundColor Cyan

# --- 1. Check Node / npm ---
if (-not (Test-CommandExists "npm")) {
    Write-Error "npm is required but not found. Install Node.js from https://nodejs.org then re-run this script."
}

# --- 2. Install spec-kit CLI ---
$specifyExists = Test-CommandExists "specify"
if ($specifyExists) {
    $currentVersion = & specify --version 2>&1
    Write-Host "  spec-kit already installed: $currentVersion" -ForegroundColor Green
} else {
    Write-Host "  Installing spec-kit CLI..." -ForegroundColor Yellow
    npm install -g @spec-kit/cli
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to install spec-kit CLI."
    }
    Write-Host "  spec-kit CLI installed." -ForegroundColor Green
}

# --- 3. Install gh-issues extension ---
Write-Host "`n  Installing gh-issues extension..." -ForegroundColor Yellow

if ($ExtensionSource -eq "local") {
    if (-not $LocalExtensionPath) {
        Write-Error "LocalExtensionPath is required when ExtensionSource is 'local'."
    }
    $resolvedPath = Resolve-Path $LocalExtensionPath -ErrorAction Stop
    Write-Host "  Source: local ($resolvedPath)" -ForegroundColor Gray
    specify extension add gh-issues --dev "$resolvedPath"
} else {
    Write-Host "  Source: release ($GhIssuesReleaseUrl)" -ForegroundColor Gray
    specify extension add gh-issues --from $GhIssuesReleaseUrl
}

if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to install gh-issues extension."
}

# --- 4. Install hackathon preset ---
if ($PresetSource -eq "skip") {
    Write-Host "`n  Skipping preset installation (PresetSource=skip)." -ForegroundColor Yellow
} else {
    Write-Host "`n  Installing hackathon-workshop preset from separate preset repository..." -ForegroundColor Yellow

    if ($PresetSource -eq "local") {
        if (-not $LocalPresetPath) {
            Write-Error "LocalPresetPath is required when PresetSource is 'local'."
        }
        $resolvedPresetPath = Resolve-Path $LocalPresetPath -ErrorAction Stop
        Write-Host "  Source: local ($resolvedPresetPath)" -ForegroundColor Gray
        specify preset add hackathon-workshop --dev "$resolvedPresetPath"
    } else {
        Write-Host "  Source: release ($HackathonPresetReleaseUrl)" -ForegroundColor Gray
        specify preset add hackathon-workshop --from $HackathonPresetReleaseUrl
    }

    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Failed to install hackathon-workshop preset. Extension commands will still work using Spec-Kit defaults."
    } else {
        Write-Host "  hackathon-workshop preset installed." -ForegroundColor Green
    }
}

# --- 5. Verify ---
Write-Host "`n  Installed extensions:" -ForegroundColor Cyan
specify extension list

Write-Host "`n  Installed presets:" -ForegroundColor Cyan
specify preset list

Write-Host "`n=== spec-kit setup complete ===" -ForegroundColor Green
Write-Host "Available commands: speckit.spec | speckit.plan | speckit.tasks | speckit.sync | speckit.wiki-sync | speckit.start" -ForegroundColor Cyan
Write-Host "See .github/instructions/spec-kit.instructions.md for usage details.`n"

