
# Lab 01 - Kafka CLI Operations

## Objective

Understand how to interact with an Apache Kafka
broker using native Kafka command-line tools.

## Prerequisites

- Docker Desktop
- Running Kafka KRaft broker
- Kafka CLI tools

## Experiments

### Experiment 01 - List Topics

Command:
`kafka-topics.sh --list`

Observation:
Inspect existing topics in the Kafka cluster.

### Experiment 02 - Create a Topic

Topic: lab-events

Partitions: 3

Replication Factor: 1

### Experiment 03 - Describe Topic

Inspect:
- Partition count
- Replication factor
- Leader
- Replicas
- ISR

### Experiment 04 - Inspect Configuration

Inspect topic-level configurations.

## Key Concepts

- Bootstrap Server
- Topic
- Partition
- Leader
- Replica
- ISR

## Observations

Document actual command outputs and findings.

## Engineering Questions

1. What is a Kafka Topic?
2. Why does Kafka divide topics into partitions?
3. What is a partition leader?
4. What does ISR represent?
5. Why is replication factor 1 insufficient for fault tolerance?

## Conclusion

Summarize the findings from the experiments.
