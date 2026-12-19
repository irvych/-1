#!/usr/bin/env bash
set -euo pipefail
: "${ART_PASSWORD:?Задайте ART_PASSWORD}"
curl -fsS -u "admin:$ART_PASSWORD" \
  http://localhost:8081/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz \
  | grep '"sha256"' | cut -d'"' -f4 | sort -u
