param(
  [Parameter(Mandatory = $true)][ValidateSet("test", "prod")][string]$Env
)

$utf8 = New-Object System.Text.UTF8Encoding($false)
$src = Join-Path $PSScriptRoot "..\environments\dev"
$dst = Join-Path $PSScriptRoot "..\environments\$Env"
New-Item -ItemType Directory -Force $dst | Out-Null

function Set-Default($text, $name, $old, $new) {
  $pattern = '(variable "' + $name + '" \{[^}]*?default\s*=\s*)' + [regex]::Escape($old)
  return [regex]::Replace($text, $pattern, ('${1}' + $new))
}

foreach ($f in "main.tf", "variables.tf", "outputs.tf", "backend.tf", "versions.tf", "terraform.tfvars.example") {
  $path = Join-Path $src $f
  if (-not (Test-Path $path)) { continue }
  $t = [System.IO.File]::ReadAllText($path)
  $t = $t.Replace("dev/terraform.tfstate", "$Env/terraform.tfstate")
  $t = $t.Replace("cloud5-dev-assets-syrine2026", "cloud5-$Env-assets-syrine2026")

  if ($f -eq "variables.tf") {
    $t = Set-Default $t "environment" '"dev"' ('"' + $Env + '"')
    if ($Env -eq "prod") {
      $t = Set-Default $t "single_nat_gateway" "true" "false"
      $t = Set-Default $t "db_multi_az" "false" "true"
      $t = Set-Default $t "db_skip_final_snapshot" "true" "false"
      $t = Set-Default $t "db_backup_retention_period" "1" "7"
      $t = Set-Default $t "max_size" "4" "6"
    }
  }

  [System.IO.File]::WriteAllText((Join-Path $dst $f), $t, $utf8)
}

Write-Host "Environnement $Env généré dans $dst"