#!/usr/bin/env bash
set -euo pipefail

IMAGE="docker-alpine-s6-pkg-list"
OUTPUT_FILE="packages-x86_64.txt"

# Build the image so the list reflects the final layers
# (base alpine + apk upgrade + s6 overlay + build deps)
docker build -t "${IMAGE}" -f Dockerfile_alpine .

docker run --rm "${IMAGE}" sh -c "apk list --installed | grep -Ev '(base|run)-deps'" > "${OUTPUT_FILE}"

if [ -z "$(git status --porcelain)" ]; then
  # Working directory clean
  echo "No changes to the package list!"
else
  # Uncommitted changes
  git add "${OUTPUT_FILE}"
  git commit -m "update package list"
  git push
fi
