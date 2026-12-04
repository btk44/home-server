#!/usr/bin/env bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/../scripts/env-helper.sh"

display_info_message() {
    printf "Warning: this container requires a PostgreSQL container to be running\n"
    printf "It will automatically set env variables to connect to the PostgreSQL container\n"
}

docker_process_env_file() { 
    # Check if postgres container is running
    if ! as_root docker ps --format '{{.Names}}' | grep -q "^postgres$"; then
        fail "Error: Postgres container is not running. Please create and run Postgres first before creating Joplin.\n"
    fi

    process_general_env_file "$SCRIPT_DIR/$1.env" "$1"
}

docker_create_container_specific_data() {
    local container_setup_dir="$SETUP_DIR/$1"

    mkdir -p "$container_setup_dir/data"
    cp "$SCRIPT_DIR/joplin.compose.yml" "$container_setup_dir/joplin.compose.yml"

    # Create Joplin database if it doesn't exist
    set -a
    . "$SETUP_DIR/.env"
    set +a
    as_root docker exec postgres psql -U "$POSTGRES_USER" -tc "SELECT 1 FROM pg_database WHERE datname = '$JOPLIN_DB_NAME'" | grep -q 1 || \
    as_root docker exec postgres psql -U "$POSTGRES_USER" -c "CREATE DATABASE \"$JOPLIN_DB_NAME\" OWNER $POSTGRES_USER;"
}

docker_post_create_actions() {   
    return 0;
}
