docker exec kafka-broker `
    /opt/kafka/bin/kafka-topics.sh `
    --bootstrap-server localhost:9092 `
    --list

if ($LASTEXITCODE -ne 0) {
    throw "Failed to list Kafka topics."
}