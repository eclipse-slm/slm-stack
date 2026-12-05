#!/usr/bin/env bash
# Prints <IMAGE>_VERSION=<tag> for every image of this repository, where the tag is the one of the first FROM line of its
# Dockerfile. The Dockerfile is the only place that names the upstream version; the tag of the image we publish is
# derived from it, so the two cannot differ.
set -euo pipefail
cd "$(dirname "$0")/.."

for dockerfile in */Dockerfile; do
  image="${dockerfile%/Dockerfile}"
  from=$(grep -m1 -E '^FROM[[:space:]]' "$dockerfile" | awk '{print $2}')
  tag="${from##*:}"
  if [[ "$from" != *:* || -z "$tag" || "$tag" == "latest" || "$tag" == *'$'* ]]; then
    echo "${dockerfile}: the first FROM line must name a fixed version (image:tag), found '${from}'" >&2
    exit 1
  fi
  name=$(echo "$image" | tr '[:lower:]-' '[:upper:]_')
  echo "${name}_VERSION=${tag}"
done
