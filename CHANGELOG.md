# v0.0.12

## Security

- Test Docker image no longer receives Akeyless credentials as build args; `docker build` now requires BuildKit `--secret` mounts (`akeyless_access_id`, `akeyless_access_key`), and the generated `akeyless.spc` is removed on exit.
- `create_plugin_config.sh` writes the config with owner-only permissions (`0600`), validates required inputs, and accepts credentials via environment variables instead of positional arguments.
- Fixed `API_URL` not being applied to the generated plugin config.

# v0.0.11

## Dependencies

- Upgraded `go-jose/go-jose/v4` to v4.1.6 and the OpenTelemetry modules (`otel`, `otel/sdk`, `otel/trace` and related exporters) to v1.47.0 to remediate high and medium vulnerabilities.

# v0.0.10

## Dependencies

- Recompiled with Go 1.26.11.
- Upgraded `steampipe-plugin-sdk` to v5.14.1 and transitive dependencies (`golang.org/x/crypto`, `golang.org/x/net`, `golang.org/x/oauth2`, `google.golang.org/grpc`, `go.opentelemetry.io/otel`, `hashicorp/go-getter`, `klauspost/compress`, `ulikunitz/xz`, `golang-jwt/jwt/v5`, `golang/glog`, `azidentity`) to remediate critical, high, medium and low vulnerabilities.

# v0.0.1

## First release

- New tables added
  - [akeyless_auth_method](https://hub.steampipe.io/plugins/akeyless-community/akeyless/tables/akeyless_auth_method)
  - [akeyless_gateway](https://hub.steampipe.io/plugins/akeyless-community/akeyless/tables/akeyless_gateway)
  - [akeyless_role](https://hub.steampipe.io/plugins/akeyless-community/akeyless/tables/akeyless_role)
  - [akeyless_item](https://hub.steampipe.io/plugins/akeyless-community/akeyless/tables/akeyless_item)
  - [akeyless_target](https://hub.steampipe.io/plugins/akeyless-community/akeyless/tables/akeyless_target)
