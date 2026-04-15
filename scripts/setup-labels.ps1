param(
  [Parameter(Mandatory = $true)]
  [string]$Repo
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  Write-Error "GitHub CLI (gh) is required."
}

$labels = @(
  @{ name = "type:epic"; color = "5319e7"; description = "High-level problem and business objective" },
  @{ name = "type:feature"; color = "1d76db"; description = "Deliverable feature under an epic" },
  @{ name = "type:task"; color = "0e8a16"; description = "Executable implementation unit" },
  @{ name = "type:architecture"; color = "c5def5"; description = "Architecture decision or design constraint" },
  @{ name = "type:bug"; color = "d73a4a"; description = "Defect or behavior mismatch" },
  @{ name = "phase:discovery"; color = "fbca04"; description = "Problem discovery phase" },
  @{ name = "phase:specification"; color = "fef2c0"; description = "Specification phase" },
  @{ name = "phase:planning"; color = "bfd4f2"; description = "Planning phase" },
  @{ name = "phase:implementation"; color = "c2e0c6"; description = "Implementation phase" },
  @{ name = "phase:verification"; color = "f9d0c4"; description = "Verification phase" },
  @{ name = "status:triage"; color = "ededed"; description = "Pending classification" },
  @{ name = "status:ready"; color = "0e8a16"; description = "Ready for implementation" },
  @{ name = "status:in-progress"; color = "1d76db"; description = "Actively being implemented" },
  @{ name = "status:blocked"; color = "d93f0b"; description = "Blocked by dependency or issue" },
  @{ name = "status:review"; color = "5319e7"; description = "Pending review" },
  @{ name = "status:done"; color = "0e8a16"; description = "Completed" }
)

foreach ($label in $labels) {
  gh label create $label.name --repo $Repo --color $label.color --description $label.description --force | Out-Null
}

Write-Host "Labels synchronized for $Repo"
