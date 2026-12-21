#!/usr/bin/env bash
# Prints the newest release tag of pgsty/silo on Docker Hub (RELEASE.<UTC timestamp>Z, without the -arm64/-distroless
# variants). Dependabot does not recognise this tag format as a version, so .github/workflows/silo-version.yml uses this.
set -euo pipefail

url='https://hub.docker.com/v2/repositories/pgsty/silo/tags?page_size=100&ordering=last_updated'
tags=""
# the tags are listed newest first; the newest release is within the first pages
for _ in 1 2 3; do
  page=$(curl -fsS --retry 3 "$url")
  tags+=$(jq -r '.results[].name' <<<"$page")$'\n'
  url=$(jq -r '.next // empty' <<<"$page")
  [[ -n "$url" ]] || break
done

latest=$(grep -E '^RELEASE\.[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}-[0-9]{2}-[0-9]{2}Z$' <<<"$tags" | sort | tail -n1 || true)
if [[ -z "$latest" ]]; then
  echo "No RELEASE tag of pgsty/silo found" >&2
  exit 1
fi
echo "$latest"
