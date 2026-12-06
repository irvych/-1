PASSWORD="PavGorko66"
SUM="0000"

curl -u admin:$PASSWORD \
  -H "X-Checksum-Sha256: $SUM" \
  -T myapp-1.0.1.tar.gz \
  -w "\nHTTP-код: %{http_code}\n" \
  http://localhost:8081/artifactory/myapp-local/myapp/1.0.1-checked/myapp-1.0.1.tar.gz
