#!/bin/sh
set -eu

# Define input parameters
ACCESS_ID="$1"
ACCESS_KEY="$2"
CONFIG_PATH="$3"
API_URL="${4:-https://api.akeyless.io}"

umask 077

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

echo "Configuration file created at ${CONFIG_PATH}"
