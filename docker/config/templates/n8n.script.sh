#!/usr/bin/env bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/../scripts/env-helper.sh"
. "$SCRIPT_DIR/../scripts/functions.sh"

display_info_message() {
    printf "Warning: this container requires a PostgreSQL container to be running\n"
    printf "It will automatically set env variables to connect to the PostgreSQL container\n"
}

docker_process_env_file() { 
    # Check if postgres container is running
    if ! as_root docker ps --format '{{.Names}}' | grep -q "^postgres$"; then
        fail "Error: Postgres container is not running. Please create and run Postgres first before creating N8N.\n"
    fi

    printf "\nN8N Encryption Key:\n"
    printf "$(openssl rand -hex 32)\n"
    printf "Please use this key as N8N_ENCRYPTION_KEY during environment setup\n\n"

    process_general_env_file "$SCRIPT_DIR/$1.env" "$1"
}

docker_create_container_specific_data() {
    local container_setup_dir="$SETUP_DIR/$1"

    mkdir -p "$container_setup_dir/data"
    mkdir -p "$container_setup_dir/local-files"
    cp "$SCRIPT_DIR/n8n.compose.yml" "$container_setup_dir/n8n.compose.yml"

    # Create N8N database if it doesn't exist
    set -a
    . "$SETUP_DIR/.env"
    set +a
    as_root docker exec postgres psql -U "$POSTGRES_USER" -tc "SELECT 1 FROM pg_database WHERE datname = '$DB_POSTGRESDB_DATABASE'" | grep -q 1 || \
    as_root docker exec postgres psql -U "$POSTGRES_USER" -c "CREATE DATABASE \"$DB_POSTGRESDB_DATABASE\" OWNER $POSTGRES_USER;"
}

docker_post_create_actions() { 
    return 0;
}
