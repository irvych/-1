#!/usr/bin/env bash
set -euo pipefail
: "${ART_PASSWORD:?Задайте ART_PASSWORD}"
VERSION=1.0.0
curl -fsS -u "admin:$ART_PASSWORD" -T "myapp-$VERSION.tar.gz" \
  "http://localhost:8081/artifactory/myapp-local/myapp/$VERSION/myapp-$VERSION.tar.gz"
