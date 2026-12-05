#!/usr/bin/env bash
# Builds or pushes the images of this repository. The tags are derived from the Dockerfiles (see versions.sh).
#
#   build/build.sh build [image...]    # all images, or the named ones
#   build/build.sh push [image...]
#   build/build.sh versions            # print the tags
set -euo pipefail
cd "$(dirname "$0")"

command="${1:-}"
[[ -n "$command" ]] || { echo "usage: $0 build|push|versions [image...]" >&2; exit 2; }
shift || true

set -a
# shellcheck disable=SC1091
source .env
eval "$(./versions.sh)"
set +a

case "$command" in
  versions) ./versions.sh ;;
  build)    docker compose build --no-cache "$@" ;;
  push)     docker compose push "$@" ;;
  *)        echo "unknown command '$command'" >&2; exit 2 ;;
esac
