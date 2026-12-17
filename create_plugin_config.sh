#!/bin/sh
set -eu

# Define input parameters (env vars avoid exposing secrets in process argv;
# positional arguments remain supported for backward compatibility)
ACCESS_ID="${AKEYLESS_ACCESS_ID:-${1:-}}"
ACCESS_KEY="${AKEYLESS_ACCESS_KEY:-${2:-}}"
CONFIG_PATH="${CONFIG_PATH:-${3:-}}"
API_URL="${API_URL:-${4:-https://api.akeyless.io}}"

: "${ACCESS_ID:?ACCESS_ID is required}"
: "${ACCESS_KEY:?ACCESS_KEY is required}"
: "${CONFIG_PATH:?CONFIG_PATH is required}"

umask 077
rm -f "${CONFIG_PATH}"

# Create the configuration file with owner-only permissions
cat <<EOF > "${CONFIG_PATH}"
connection "akeyless" {
    plugin      = "local/akeyless"
    access_type = "api_key"
    access_id   = "${ACCESS_ID}"
    access_key  = "${ACCESS_KEY}"
    api_url     = "${API_URL}"
}
EOF
chmod 600 "${CONFIG_PATH}"

echo "Configuration file created at ${CONFIG_PATH}"
