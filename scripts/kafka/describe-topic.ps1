param(
    [Parameter(Mandatory = $true)]
    [string]$TopicName
)

docker exec kafka-broker `
    /opt/kafka/bin/kafka-topics.sh `
    --bootstrap-server localhost:9092 `
    --describe `
    --topic $TopicName

if ($LASTEXITCODE -ne 0) {
    throw "Failed to describe topic: $TopicName"
}