# 10X Vibe Marketer - Database Query Helper (Windows)
# Developed by 10x.in
# Usage: powershell -File db/helpers/db-query.ps1 -Query "SELECT * FROM campaigns LIMIT 5"

param(
    [Parameter(Mandatory=$true)]
    [string]$Query,
    [string]$Format = "csv"
)

$DbPassword = $env:DB_PASSWORD
if (-not $DbPassword) { $DbPassword = "tenx_marketer_2024" }
$DbHost = if ($env:DB_HOST) { $env:DB_HOST } else { "localhost" }
$DbPort = if ($env:DB_PORT) { $env:DB_PORT } else { "5432" }
$DbUser = if ($env:DB_USER) { $env:DB_USER } else { "postgres" }
$DbName = if ($env:DB_NAME) { $env:DB_NAME } else { "postgres" }

$env:PGPASSWORD = $DbPassword

# Try Docker exec first
$dockerRunning = docker ps --filter "name=10x-marketer-db" --format "{{.Names}}" 2>$null
if ($dockerRunning -eq "10x-marketer-db") {
    if ($Format -eq "csv") {
        docker exec 10x-marketer-db psql -U $DbUser -d $DbName -c $Query --csv
    } else {
        docker exec 10x-marketer-db psql -U $DbUser -d $DbName -c $Query
    }
} elseif (Get-Command psql -ErrorAction SilentlyContinue) {
    if ($Format -eq "csv") {
        psql -h $DbHost -p $DbPort -U $DbUser -d $DbName -c $Query --csv
    } else {
        psql -h $DbHost -p $DbPort -U $DbUser -d $DbName -c $Query
    }
} else {
    Write-Error "No database connection available. Run /setup to configure DoltgreSQL."
    exit 1
}
