#!/usr/bin/env bash
# 10X Vibe Marketer - DoltgreSQL Setup (macOS/Linux)
# Developed by 10x.in

set -euo pipefail

# --- Variables ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
DOCKER_COMPOSE="$PROJECT_ROOT/docker-compose.yml"
CONTAINER_NAME="10x-marketer-db"
DB_PORT=5432
DB_PASSWORD="tenx_marketer_2024"
DB_USER="postgres"
DB_NAME="postgres"
INIT_DIR="$PROJECT_ROOT/db/init"
MCP_CONFIG="$PROJECT_ROOT/.mcp.json"

# --- Colors ---
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
GRAY='\033[0;37m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# --- Functions ---

test_docker_available() {
    docker info > /dev/null 2>&1
}

test_container_running() {
    local result
    result=$(docker ps --filter "name=$CONTAINER_NAME" --format "{{.Names}}" 2>/dev/null)
    [ "$result" = "$CONTAINER_NAME" ]
}

test_container_exists() {
    local result
    result=$(docker ps -a --filter "name=$CONTAINER_NAME" --format "{{.Names}}" 2>/dev/null)
    [ "$result" = "$CONTAINER_NAME" ]
}

test_dolt_binary_available() {
    command -v doltgresql &>/dev/null
}

test_port_listening() {
    if command -v pg_isready &>/dev/null; then
        pg_isready -h localhost -p "$DB_PORT" -q 2>/dev/null
    elif command -v nc &>/dev/null; then
        nc -z localhost "$DB_PORT" 2>/dev/null
    else
        # Fallback: try /dev/tcp (bash-specific)
        (echo >/dev/tcp/localhost/"$DB_PORT") 2>/dev/null
    fi
}

wait_for_database() {
    local max_retries=${1:-15}
    local delay=${2:-2}
    echo -e "  ${GRAY}Waiting for database to be ready...${NC}"
    for i in $(seq 1 "$max_retries"); do
        if test_port_listening; then
            echo -e "  ${GREEN}Database is accepting connections.${NC}"
            return 0
        fi
        sleep "$delay"
        echo -e "  ${GRAY}Retry $i/$max_retries...${NC}"
    done
    echo -e "  ${RED}Database did not become ready in time.${NC}"
    return 1
}

initialize_schema() {
    echo -e "  ${CYAN}Initializing database schema...${NC}"
    export PGPASSWORD="$DB_PASSWORD"

    if [ ! -d "$INIT_DIR" ]; then
        echo -e "  ${YELLOW}No init directory found at $INIT_DIR — skipping schema init.${NC}"
        return
    fi

    local sql_files
    sql_files=$(find "$INIT_DIR" -name "*.sql" -type f 2>/dev/null | sort)
    if [ -z "$sql_files" ]; then
        echo -e "  ${YELLOW}No SQL files found in $INIT_DIR — skipping schema init.${NC}"
        return
    fi

    while IFS= read -r file; do
        local filename
        filename=$(basename "$file")
        echo -e "  ${GRAY}Running $filename...${NC}"

        if test_container_running; then
            docker exec -i "$CONTAINER_NAME" psql -U "$DB_USER" -d "$DB_NAME" < "$file"
        elif command -v psql &>/dev/null; then
            psql -h localhost -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" -f "$file"
        else
            echo -e "  ${YELLOW}WARNING: Cannot run SQL — no psql or Docker available.${NC}"
            return
        fi
    done <<< "$sql_files"

    echo -e "  ${GREEN}Schema initialization complete.${NC}"
}

update_mcp_config() {
    echo -e "  ${CYAN}Updating MCP configuration...${NC}"

    local mcp_entry
    mcp_entry=$(cat <<'ENTRY'
{
  "_category": "database",
  "_description": "DoltgreSQL Marketing Intelligence Database",
  "command": "npx",
  "args": ["-y", "@modelcontextprotocol/server-postgres", "postgresql://postgres:tenx_marketer_2024@localhost:5432/postgres?sslmode=disable"]
}
ENTRY
)

    # Read existing config or create skeleton
    local config
    if [ -f "$MCP_CONFIG" ]; then
        config=$(cat "$MCP_CONFIG")
    else
        config='{"mcpServers":{}}'
    fi

    # Check if marketing-db already present
    local has_entry=false
    if command -v jq &>/dev/null; then
        if echo "$config" | jq -e '.mcpServers["marketing-db"]' > /dev/null 2>&1; then
            has_entry=true
        fi
    elif command -v python3 &>/dev/null; then
        if python3 -c "import json,sys; d=json.load(sys.stdin); sys.exit(0 if 'marketing-db' in d.get('mcpServers',{}) else 1)" <<< "$config" 2>/dev/null; then
            has_entry=true
        fi
    else
        # Rough string check fallback
        if echo "$config" | grep -q '"marketing-db"'; then
            has_entry=true
        fi
    fi

    if [ "$has_entry" = true ]; then
        echo -e "  ${GRAY}MCP config already has marketing-db entry.${NC}"
        return
    fi

    # Add the entry
    if command -v jq &>/dev/null; then
        echo "$config" | jq --argjson entry "$mcp_entry" '.mcpServers["marketing-db"] = $entry' > "$MCP_CONFIG"
    elif command -v python3 &>/dev/null; then
        python3 -c "
import json, sys
config = json.loads(sys.stdin.read())
entry = json.loads('''$mcp_entry''')
if 'mcpServers' not in config:
    config['mcpServers'] = {}
config['mcpServers']['marketing-db'] = entry
print(json.dumps(config, indent=2))
" <<< "$config" > "$MCP_CONFIG"
    else
        echo -e "  ${YELLOW}WARNING: Neither jq nor python3 found — cannot update .mcp.json automatically.${NC}"
        echo -e "  ${YELLOW}Please add the marketing-db MCP entry manually.${NC}"
        return
    fi

    echo -e "  ${GREEN}MCP config updated with marketing-db entry.${NC}"
}

# --- Main Flow ---

echo ""
echo -e "${CYAN}=============================================${NC}"
echo -e "${CYAN}  10X Vibe Marketer - DoltgreSQL Setup${NC}"
echo -e "${GRAY}  Developed by 10x.in${NC}"
echo -e "${CYAN}=============================================${NC}"
echo ""
echo -e "${CYAN}Setting up DoltgreSQL marketing database...${NC}"
echo ""

db_method="Not installed"
db_status="Disconnected"
mcp_status="Skipped"

# Step 1: Check Docker
if test_docker_available; then
    echo -e "${GREEN}[Step 1] Docker detected.${NC}"

    if test_container_running; then
        echo -e "  ${GREEN}Container '$CONTAINER_NAME' is already running.${NC}"
        db_method="Docker"
        if test_port_listening; then
            db_status="Connected"
        fi
        update_mcp_config
        mcp_status="Configured"

    elif test_container_exists; then
        echo -e "  ${YELLOW}Container '$CONTAINER_NAME' exists but is stopped. Starting...${NC}"
        docker start "$CONTAINER_NAME"
        if wait_for_database; then
            db_method="Docker"
            db_status="Connected"
            initialize_schema
            update_mcp_config
            mcp_status="Configured"
        else
            db_method="Docker"
            db_status="Disconnected"
        fi

    else
        echo -e "  ${YELLOW}No existing container. Starting with docker compose...${NC}"
        if [ -f "$DOCKER_COMPOSE" ]; then
            cd "$PROJECT_ROOT"
            docker compose up -d
            if wait_for_database; then
                db_method="Docker"
                db_status="Connected"
                initialize_schema
                update_mcp_config
                mcp_status="Configured"
            else
                db_method="Docker"
                db_status="Disconnected"
            fi
        else
            echo -e "  ${YELLOW}WARNING: docker-compose.yml not found at $DOCKER_COMPOSE${NC}"
            echo -e "  ${YELLOW}Cannot start container without compose file.${NC}"
        fi
    fi

else
    echo -e "${YELLOW}[Step 1] Docker not available.${NC}"

    # Step 2: Check Dolt binary
    if test_dolt_binary_available; then
        echo -e "${GREEN}[Step 2] DoltgreSQL binary detected.${NC}"

        if test_port_listening; then
            echo -e "  ${GREEN}DoltgreSQL server already running on port $DB_PORT.${NC}"
            db_method="Binary"
            db_status="Connected"
            update_mcp_config
            mcp_status="Configured"
        else
            echo -e "  ${YELLOW}Starting DoltgreSQL server in background...${NC}"
            nohup doltgresql > /dev/null 2>&1 &
            if wait_for_database; then
                db_method="Binary"
                db_status="Connected"
                initialize_schema
                update_mcp_config
                mcp_status="Configured"
            else
                db_method="Binary"
                db_status="Disconnected"
            fi
        fi

    else
        # Step 3: Guide user
        echo -e "${YELLOW}[Step 2] DoltgreSQL binary not found.${NC}"
        echo ""
        echo -e "${YELLOW}DoltgreSQL not found. Install one of:${NC}"
        echo -e "  ${WHITE}[Option 1] Docker Desktop: https://www.docker.com/products/docker-desktop/${NC}"
        echo -e "  ${WHITE}[Option 2] DoltgreSQL binary: https://github.com/dolthub/doltgresql/releases${NC}"
        echo ""
        echo -e "${GRAY}After installing, run this script again.${NC}"
        exit 1
    fi
fi

# --- Summary ---
echo ""
echo -e "${CYAN}=============================================${NC}"
echo -e "${CYAN}  Setup Summary${NC}"
echo -e "${CYAN}=============================================${NC}"

echo -e "  ${WHITE}DoltgreSQL : $db_method${NC}"

if [ "$db_status" = "Connected" ]; then
    echo -e "  ${GREEN}Status     : $db_status${NC}"
else
    echo -e "  ${RED}Status     : $db_status${NC}"
fi

if [ "$mcp_status" = "Configured" ]; then
    echo -e "  ${GREEN}MCP        : $mcp_status${NC}"
else
    echo -e "  ${YELLOW}MCP        : $mcp_status${NC}"
fi

echo -e "${CYAN}=============================================${NC}"
echo ""
