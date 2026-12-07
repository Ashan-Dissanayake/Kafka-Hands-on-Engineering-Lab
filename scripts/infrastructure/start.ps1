$composeFile = "docker/docker-compose.yml"

docker compose -f $composeFile up -d

if ($LASTEXITCODE -ne 0) {
    throw "Failed to start Kafka infrastructure."
}

Write-Host "Kafka infrastructure started."