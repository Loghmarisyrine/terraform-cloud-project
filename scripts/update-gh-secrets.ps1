$ErrorActionPreference = "Stop"
$root = Join-Path $PSScriptRoot ".."
Set-Location $root

# Identifiants temporaires du lab
$map = @{}
Get-Content "$HOME\.aws\credentials" | Where-Object { $_ -match "=" } | ForEach-Object {
  $k, $v = $_ -split "=", 2
  $map[$k.Trim()] = $v.Trim()
}

$names = @{
  aws_access_key_id     = "AWS_ACCESS_KEY_ID"
  aws_secret_access_key = "AWS_SECRET_ACCESS_KEY"
  aws_session_token     = "AWS_SESSION_TOKEN"
}
foreach ($k in $names.Keys) {
  if (-not $map.ContainsKey($k)) { throw "Cle manquante dans credentials : $k" }
  gh secret set $names[$k] --body $map[$k]
}

# Variables Terraform sensibles
$pw = (Select-String -Path "environments\dev\secrets.auto.tfvars" -Pattern 'db_password\s*=\s*"([^"]+)"').Matches[0].Groups[1].Value
gh secret set TF_VAR_db_password --body $pw

$owner = (Select-String -Path "environments\dev\terraform.tfvars" -Pattern 'owner\s*=\s*"([^"]+)"').Matches[0].Groups[1].Value
gh secret set TF_VAR_owner --body $owner

Write-Host "Secrets mis a jour :"
gh secret list