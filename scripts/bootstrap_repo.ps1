if (-not (Test-Path ".git")) {
  git init | Out-Null
  git branch -M main
}
New-Item -ItemType Directory -Force -Path docs, projects, runbooks | Out-Null
Write-Host "Repo bootstrapped. Copy .env.example to .env and fill values."
