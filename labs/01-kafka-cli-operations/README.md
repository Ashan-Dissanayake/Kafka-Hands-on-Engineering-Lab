# Lab 01 - Kafka CLI Operations

## Overview

This lab explores how to interact with an Apache Kafka broker using native Kafka command-line tools.

The objective is to understand basic Kafka administration operations, including topic creation, metadata inspection, and topic configuration inspection.

All experiments are performed using Kafka CLI tools inside a Docker container without developing a backend application.

## Objectives

- Understand the purpose of Kafka CLI tools.
- Connect to a Kafka broker using a bootstrap server.
- List existing Kafka topics.
- Create and describe Kafka topics.
- Inspect topic metadata.
- Inspect topic-level configurations.

## Environment

| Component | Configuration |
|---|---|
| Apache Kafka | 4.1.1 |
| Deployment | Docker Desktop |
| Orchestration | Docker Compose |
| Metadata Management | KRaft |
| Broker | Single-node |
| Node ID | 1 |
| Topic | lab-events |
| Partitions | 3 |
| Replication Factor | 1 |

## Prerequisites

- Docker Desktop
- Running Kafka KRaft broker
- Kafka CLI tools available inside the Kafka container

## Kafka CLI Tools

| Tool | Responsibility |
|---|---|
| kafka-topics.sh | Topic administration |
| kafka-configs.sh | Configuration inspection and management |
| kafka-broker-api-versions.sh | Broker API capability inspection |
| kafka-console-producer.sh | Publishing records |
| kafka-console-consumer.sh | Consuming records |
| kafka-consumer-groups.sh | Consumer group administration |

## Experiments

### Experiment 01 - List Existing Topics

**Objective:** Inspect topics available in the Kafka cluster.

Command:

```powershell
docker exec kafka-broker /opt/kafka/bin/kafka-topics.sh --bootstrap-server localhost:9092 --list
```

**Observation:**

The command retrieves the list of topics available in the Kafka cluster.

A newly initialized cluster may return an empty result if no topics have been created.

### Experiment 02 - Create a Kafka Topic

**Objective:** Create a topic named `lab-events` with three partitions.

Command:

```powershell
docker exec kafka-broker /opt/kafka/bin/kafka-topics.sh --bootstrap-server localhost:9092 --create --topic lab-events --partitions 3 --replication-factor 1
```

**Configuration:**

| Property | Value |
|---|---|
| Topic Name | lab-events |
| Partition Count | 3 |
| Replication Factor | 1 |

**Expected Result:**

```text
Created topic lab-events.
```

**Observation:**

The topic was successfully created with three partitions.

Kafka topics provide logical organization for records, while partitions provide the underlying structure for record storage and parallelism.

### Experiment 03 - Describe Topic Metadata

**Objective:** Inspect the metadata associated with the newly created topic.

Command:

```powershell
docker exec kafka-broker /opt/kafka/bin/kafka-topics.sh --bootstrap-server localhost:9092 --describe --topic lab-events
```

**Expected Metadata:**

- Topic name
- Partition count
- Replication factor
- Partition leader
- Replica assignments
- In-Sync Replicas (ISR)

**Observed Configuration:**

| Property | Expected Value |
|---|---|
| Topic | lab-events |
| Partition Count | 3 |
| Replication Factor | 1 |
| Leader | Broker 1 |
| Replicas | Broker 1 |
| ISR | Broker 1 |

**Observation:**

The topic contains three partitions.

Since the cluster has only one broker, all three partitions are assigned to broker 1.

Each partition has one replica, and that replica is also the partition leader.

### Experiment 04 - Inspect Topic Configuration

**Objective:** Inspect configuration overrides associated with the topic.

Command:

```powershell
docker exec kafka-broker /opt/kafka/bin/kafka-configs.sh --bootstrap-server localhost:9092 --entity-type topics --entity-name lab-events --describe
```

**Observation:**

The command inspects topic-level configuration overrides.

An empty custom configuration result does not mean the topic has no configuration. Kafka also applies broker-level and default configuration values.

## Core Concepts

### Bootstrap Server

An initial broker address used by Kafka clients to connect to a Kafka cluster and discover cluster metadata.

### Topic

A logical category or stream name used to organize Kafka records.

### Partition

A topic is divided into partitions. Each partition is an ordered sequence of records.

### Partition Leader

The broker responsible for handling reads and writes for a partition.

### Replica

A copy of a partition maintained on a broker.

### In-Sync Replicas (ISR)

Replicas considered sufficiently synchronized with the partition leader according to Kafka's replication rules.

### Replication Factor

The number of replicas maintained for each partition.

## Engineering Questions

**1. Why does Kafka use partitions?**

Partitions allow Kafka to distribute data across brokers and support parallel processing.

**2. Does Kafka guarantee ordering across all partitions?**

No. Ordering is guaranteed within an individual partition, not across multiple partitions.

**3. What is the responsibility of a partition leader?**

The leader handles client read and write requests for its partition.

**4. What does ISR represent?**

ISR represents replicas that are sufficiently caught up with the leader.

**5. Why is replication factor 1 insufficient for fault tolerance?**

There is no additional replica available to serve as a replacement if the only broker holding the partition fails.

## Limitations

- The lab uses a single-broker cluster.
- Replication behavior cannot be meaningfully tested with a replication factor of one.
- Broker-level fault tolerance is not demonstrated.
- Advanced topic configuration experiments are reserved for later labs.

## Conclusion

This lab established the foundation for Kafka administration through native CLI tools.

Topics were created and inspected, and the relationship between partitions, leaders, replicas, and ISR was explored.

These concepts provide the foundation for subsequent producer, consumer, and distributed messaging experiments.