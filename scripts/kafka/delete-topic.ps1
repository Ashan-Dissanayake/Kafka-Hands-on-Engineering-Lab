param(
    [Parameter(Mandatory = $true)]
    [string]$TopicName
)

$confirmation = Read-Host "Delete topic '$TopicName'? (yes/no)"

if ($confirmation -ne "yes") {
    Write-Host "Deletion cancelled."
    return
}

docker exec kafka-broker `
    /opt/kafka/bin/kafka-topics.sh `
    --bootstrap-server localhost:9092 `
    --delete `
    --topic $TopicName

if ($LASTEXITCODE -ne 0) {
    throw "Failed to delete topic: $TopicName"
}

Write-Host "Topic deletion requested: $TopicName"