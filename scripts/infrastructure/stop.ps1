$composeFile = "docker/docker-compose.yml"

docker compose -f $composeFile down

if ($LASTEXITCODE -ne 0) {
    throw "Failed to stop Kafka infrastructure."
}

Write-Host "Kafka infrastructure stopped."