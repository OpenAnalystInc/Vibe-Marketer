# 10X Vibe Marketer - DoltgreSQL Setup (Windows)
# Developed by 10x.in

$ErrorActionPreference = "Stop"

# --- Variables ---
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$DockerCompose = Join-Path $ProjectRoot "docker-compose.yml"
$ContainerName = "10x-marketer-db"
$DbPort = 5432
$DbPassword = "tenx_marketer_2024"
$DbUser = "postgres"
$DbName = "postgres"
$InitDir = Join-Path $ProjectRoot "db" "init"
$McpConfig = Join-Path $ProjectRoot ".mcp.json"

# --- Functions ---

function Test-DockerAvailable {
    try {
        docker info 2>&1 | Out-Null
        return $LASTEXITCODE -eq 0
    } catch {
        return $false
    }
}

function Test-ContainerRunning {
    try {
        $result = docker ps --filter "name=$ContainerName" --format "{{.Names}}" 2>$null
        return ($result -eq $ContainerName)
    } catch {
        return $false
    }
}

function Test-ContainerExists {
    try {
        $result = docker ps -a --filter "name=$ContainerName" --format "{{.Names}}" 2>$null
        return ($result -eq $ContainerName)
    } catch {
        return $false
    }
}

function Test-DoltBinaryAvailable {
    return $null -ne (Get-Command doltgresql -ErrorAction SilentlyContinue)
}

function Test-PortListening {
    try {
        $result = Test-NetConnection -ComputerName localhost -Port $DbPort -WarningAction SilentlyContinue
        return $result.TcpTestSucceeded
    } catch {
        return $false
    }
}

function Wait-ForDatabase {
    param([int]$MaxRetries = 15, [int]$DelaySeconds = 2)
    Write-Host "  Waiting for database to be ready..." -ForegroundColor Gray
    for ($i = 1; $i -le $MaxRetries; $i++) {
        if (Test-PortListening) {
            Write-Host "  Database is accepting connections." -ForegroundColor Green
            return $true
        }
        Start-Sleep -Seconds $DelaySeconds
        Write-Host "  Retry $i/$MaxRetries..." -ForegroundColor Gray
    }
    Write-Host "  Database did not become ready in time." -ForegroundColor Red
    return $false
}

function Initialize-Schema {
    Write-Host "  Initializing database schema..." -ForegroundColor Cyan
    $env:PGPASSWORD = $DbPassword

    $sqlFiles = Get-ChildItem -Path $InitDir -Filter "*.sql" -ErrorAction SilentlyContinue | Sort-Object Name
    if ($sqlFiles.Count -eq 0) {
        Write-Host "  No SQL files found in $InitDir — skipping schema init." -ForegroundColor Yellow
        return
    }

    foreach ($file in $sqlFiles) {
        Write-Host "  Running $($file.Name)..." -ForegroundColor Gray
        if (Test-ContainerRunning) {
            Get-Content $file.FullName -Raw | docker exec -i $ContainerName psql -U $DbUser -d $DbName
        } elseif (Get-Command psql -ErrorAction SilentlyContinue) {
            psql -h localhost -p $DbPort -U $DbUser -d $DbName -f $file.FullName
        } else {
            Write-Host "  WARNING: Cannot run SQL — no psql or Docker available." -ForegroundColor Yellow
            return
        }
        if ($LASTEXITCODE -ne 0) {
            Write-Host "  WARNING: $($file.Name) returned exit code $LASTEXITCODE" -ForegroundColor Yellow
        }
    }
    Write-Host "  Schema initialization complete." -ForegroundColor Green
}

function Update-McpConfig {
    Write-Host "  Updating MCP configuration..." -ForegroundColor Cyan
    $mcpEntry = @{
        "_category"    = "database"
        "_description" = "DoltgreSQL Marketing Intelligence Database"
        "command"      = "npx"
        "args"         = @("-y", "@modelcontextprotocol/server-postgres", "postgresql://${DbUser}:${DbPassword}@localhost:${DbPort}/${DbName}?sslmode=disable")
    }

    if (Test-Path $McpConfig) {
        try {
            $config = Get-Content $McpConfig -Raw | ConvertFrom-Json
        } catch {
            Write-Host "  WARNING: Could not parse .mcp.json — skipping MCP update." -ForegroundColor Yellow
            return
        }
    } else {
        $config = [PSCustomObject]@{ mcpServers = [PSCustomObject]@{} }
    }

    # Ensure mcpServers property exists
    if (-not ($config.PSObject.Properties.Name -contains "mcpServers")) {
        $config | Add-Member -NotePropertyName "mcpServers" -NotePropertyValue ([PSCustomObject]@{})
    }

    # Add marketing-db entry if not present
    if (-not ($config.mcpServers.PSObject.Properties.Name -contains "marketing-db")) {
        $config.mcpServers | Add-Member -NotePropertyName "marketing-db" -NotePropertyValue ([PSCustomObject]$mcpEntry)
        $config | ConvertTo-Json -Depth 10 | Set-Content $McpConfig -Encoding UTF8
        Write-Host "  MCP config updated with marketing-db entry." -ForegroundColor Green
    } else {
        Write-Host "  MCP config already has marketing-db entry." -ForegroundColor Gray
    }
}

# --- Main Flow ---

Write-Host ""
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "  10X Vibe Marketer - DoltgreSQL Setup" -ForegroundColor Cyan
Write-Host "  Developed by 10x.in" -ForegroundColor Gray
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Setting up DoltgreSQL marketing database..." -ForegroundColor Cyan
Write-Host ""

$dbMethod = "Not installed"
$dbStatus = "Disconnected"
$mcpStatus = "Skipped"

# Step 1: Check Docker
if (Test-DockerAvailable) {
    Write-Host "[Step 1] Docker detected." -ForegroundColor Green

    if (Test-ContainerRunning) {
        Write-Host "  Container '$ContainerName' is already running." -ForegroundColor Green
        $dbMethod = "Docker"
        if (Test-PortListening) {
            $dbStatus = "Connected"
        }
        Update-McpConfig
        $mcpStatus = "Configured"

    } elseif (Test-ContainerExists) {
        Write-Host "  Container '$ContainerName' exists but is stopped. Starting..." -ForegroundColor Yellow
        docker start $ContainerName
        if (Wait-ForDatabase) {
            $dbMethod = "Docker"
            $dbStatus = "Connected"
            Initialize-Schema
            Update-McpConfig
            $mcpStatus = "Configured"
        } else {
            $dbMethod = "Docker"
            $dbStatus = "Disconnected"
        }

    } else {
        Write-Host "  No existing container. Starting with docker compose..." -ForegroundColor Yellow
        if (Test-Path $DockerCompose) {
            Push-Location $ProjectRoot
            docker compose up -d
            Pop-Location
            if (Wait-ForDatabase) {
                $dbMethod = "Docker"
                $dbStatus = "Connected"
                Initialize-Schema
                Update-McpConfig
                $mcpStatus = "Configured"
            } else {
                $dbMethod = "Docker"
                $dbStatus = "Disconnected"
            }
        } else {
            Write-Host "  WARNING: docker-compose.yml not found at $DockerCompose" -ForegroundColor Yellow
            Write-Host "  Cannot start container without compose file." -ForegroundColor Yellow
        }
    }

} else {
    Write-Host "[Step 1] Docker not available." -ForegroundColor Yellow

    # Step 2: Check Dolt binary
    if (Test-DoltBinaryAvailable) {
        Write-Host "[Step 2] DoltgreSQL binary detected." -ForegroundColor Green

        if (Test-PortListening) {
            Write-Host "  DoltgreSQL server already running on port $DbPort." -ForegroundColor Green
            $dbMethod = "Binary"
            $dbStatus = "Connected"
            Update-McpConfig
            $mcpStatus = "Configured"
        } else {
            Write-Host "  Starting DoltgreSQL server in background..." -ForegroundColor Yellow
            Start-Process -FilePath "doltgresql" -WindowStyle Hidden
            if (Wait-ForDatabase) {
                $dbMethod = "Binary"
                $dbStatus = "Connected"
                Initialize-Schema
                Update-McpConfig
                $mcpStatus = "Configured"
            } else {
                $dbMethod = "Binary"
                $dbStatus = "Disconnected"
            }
        }

    } else {
        # Step 3: Guide user
        Write-Host "[Step 2] DoltgreSQL binary not found." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "DoltgreSQL not found. Install one of:" -ForegroundColor Yellow
        Write-Host "  [Option 1] Docker Desktop: https://www.docker.com/products/docker-desktop/" -ForegroundColor White
        Write-Host "  [Option 2] DoltgreSQL binary: https://github.com/dolthub/doltgresql/releases" -ForegroundColor White
        Write-Host ""
        Write-Host "After installing, run this script again." -ForegroundColor Gray
        exit 1
    }
}

# --- Summary ---
Write-Host ""
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "  Setup Summary" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "  DoltgreSQL : $dbMethod" -ForegroundColor White
Write-Host "  Status     : $dbStatus" -ForegroundColor $(if ($dbStatus -eq "Connected") { "Green" } else { "Red" })
Write-Host "  MCP        : $mcpStatus" -ForegroundColor $(if ($mcpStatus -eq "Configured") { "Green" } else { "Yellow" })
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""
