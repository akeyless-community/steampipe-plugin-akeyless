# syntax=docker/dockerfile:1
ARG GO_VERSION
FROM golang:1.26.11-alpine AS builder

WORKDIR /src

COPY . .

RUN go mod download

RUN GOOS=linux go build -o /build/akeyless.plugin

########################################################
# Plugin tests
FROM debian:12-slim AS plugintest

ARG API_URL=https://api.akeyless.io

RUN apt-get update -y && \
    apt-get install -y curl wget && \
    useradd -m steampipe && \
    /bin/sh -c "$(curl -fsSL https://steampipe.io/install/steampipe.sh)"

USER steampipe:steampipe

WORKDIR /home/steampipe

#init steampipe folders
RUN steampipe query "select 1;"

#Copy plugin as local
COPY --from=builder  /build/akeyless.plugin /home/steampipe/.steampipe/plugins/local/akeyless/akeyless.plugin

#Copy script to create plugin config
COPY   --chown=steampipe:steampipe create_plugin_config.sh  /home/steampipe/create_plugin_config.sh

# Run plugin tests using BuildKit secrets so credentials are never persisted in image layers:
#   docker build --target plugintest \
#     --secret id=akeyless_access_id,env=AKEYLESS_ACCESS_ID \
#     --secret id=akeyless_access_key,env=AKEYLESS_ACCESS_KEY .
RUN --mount=type=secret,id=akeyless_access_id,uid=1000,gid=1000 \
    --mount=type=secret,id=akeyless_access_key,uid=1000,gid=1000 \
    set -eu && \
    CONFIG_FILE="/home/steampipe/.steampipe/config/akeyless.spc" && \
    trap 'rm -f "$CONFIG_FILE"' EXIT && \
    chmod +x create_plugin_config.sh && \
    ./create_plugin_config.sh "$(cat /run/secrets/akeyless_access_id)" "$(cat /run/secrets/akeyless_access_key)" "$CONFIG_FILE" "${API_URL}" && \
    steampipe query "SELECT role_name FROM akeyless.akeyless_role;" && sleep 1s && \
    steampipe query "SELECT item_name FROM akeyless.akeyless_item;" && sleep 1s && \
    steampipe query "SELECT auth_method_name FROM akeyless.akeyless_auth_method;" && sleep 1s && \
    steampipe query "SELECT target_name FROM akeyless.akeyless_target;" && sleep 1s && \
    steampipe query "SELECT cluster_name FROM akeyless.akeyless_gateway;" && sleep 1s

