param(
    [Parameter(Mandatory = $true)]
    [string]$TopicName,

    [int]$Partitions = 3,

    [int]$ReplicationFactor = 1
)

docker exec kafka-broker `
    /opt/kafka/bin/kafka-topics.sh `
    --bootstrap-server localhost:9092 `
    --create `
    --topic $TopicName `
    --partitions $Partitions `
    --replication-factor $ReplicationFactor

if ($LASTEXITCODE -ne 0) {
    throw "Failed to create topic: $TopicName"
}