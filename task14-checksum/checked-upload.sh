#!/usr/bin/env bash
set -euo pipefail
: "${ART_PASSWORD:?Задайте ART_PASSWORD}"
file=myapp-1.0.1.tar.gz
sum=$(sha256sum "$file" | cut -d' ' -f1)
if [[ ${1:-} == --bad ]]; then sum=0000; fi
curl -sS -u "admin:$ART_PASSWORD" -H "X-Checksum-Sha256: $sum" \
  -T "$file" -w '\nHTTP-код: %{http_code}\n' \
  "http://localhost:8081/artifactory/myapp-local/myapp/1.0.1-checked/$file"
