# Lab 02 - Kafka Producers and Consumers

## Overview

This lab explores the fundamental messaging workflow of Apache Kafka using native command-line producer and consumer applications.

The objective is to understand how records are published to Kafka topics, stored in partitions, and retrieved by consumers.

The experiments also explore message keys, consumer starting positions, and the behavior of previously published records.

No backend application or custom producer/consumer implementation is required.

## Objectives

- Understand the Kafka producer and consumer roles.
- Publish records using Kafka Console Producer.
- Retrieve records using Kafka Console Consumer.
- Understand consumer starting positions.
- Explore message keys and values.
- Observe key-based partition assignment.
- Understand basic record persistence behavior.

## Environment

| Component | Configuration |
|---|---|
| Apache Kafka | 4.1.1 |
| Deployment | Docker Desktop |
| Metadata Management | KRaft |
| Broker | Single-node |
| Topic | lab-events |
| Partitions | 3 |
| Replication Factor | 1 |

## Prerequisites

- Docker Desktop
- Running Kafka broker
- `lab-events` topic with three partitions
- Kafka CLI tools

## Message Flow

```text
Producer
   |
   | Publish Record
   v
Kafka Broker
   |
   v
Topic: lab-events
   |
   +---- Partition 0
   |
   +---- Partition 1
   |
   +---- Partition 2
   |
   v
Consumer
   |
   | Retrieve Records
   v
Application / Client
```

## Experiments

### Experiment 01 - Basic Message Production

**Objective:** Publish records to a Kafka topic using the console producer.

Command:

```powershell
docker exec -it kafka-broker /opt/kafka/bin/kafka-console-producer.sh --bootstrap-server localhost:9092 --topic lab-events
```

Sample messages:

```text
Hello Kafka
First Kafka Message
Learning Producers
Kafka Hands-on Lab
```

**Observation:**

Each line entered into the console producer is published as an individual Kafka record.

Pressing Enter submits the record to Kafka.

The producer can publish records without requiring an active consumer.

### Experiment 02 - Basic Message Consumption

**Objective:** Retrieve previously published records.

Command:

```powershell
docker exec -it kafka-broker /opt/kafka/bin/kafka-console-consumer.sh --bootstrap-server localhost:9092 --topic lab-events --from-beginning
```

**Observation:**

The consumer retrieves available records from the beginning of the topic's partitions.

Previously published records remain available after consumption.

Kafka does not delete a record simply because a consumer has read it.

Record retention and cleanup policies determine how long records remain available.

### Experiment 03 - Consumer Starting Position

**Objective:** Compare consumer behavior with and without `--from-beginning`.

**Scenario A - Without `--from-beginning`**

Start a consumer without specifying a starting position:

```powershell
docker exec -it kafka-broker /opt/kafka/bin/kafka-console-consumer.sh --bootstrap-server localhost:9092 --topic lab-events
```

Publish new messages using another producer session.

Observe the records received by the consumer.

**Scenario B - With `--from-beginning`**

Start another consumer:

```powershell
docker exec -it kafka-broker /opt/kafka/bin/kafka-console-consumer.sh --bootstrap-server localhost:9092 --topic lab-events --from-beginning
```

Observe the available historical records.

**Observation:**

The `--from-beginning` option requests consumption from the earliest available offsets instead of relying on the consumer's normal starting-position behavior.

Without an existing committed offset, a consumer's initial position depends on the configured `auto.offset.reset` policy, which defaults to `latest` in standard Kafka configurations.

With an existing committed offset, the consumer normally resumes from that committed position.

### Experiment 04 - Message Keys and Values

**Objective:** Publish records containing explicit message keys and values.

Command:

```powershell
docker exec -it kafka-broker /opt/kafka/bin/kafka-console-producer.sh --bootstrap-server localhost:9092 --topic lab-events --property parse.key=true --property key.separator=:
```

Sample records:

```text
user-101:Ashan
user-102:John
user-101:Updated Ashan
user-103:David
```

**Record Structure:**

| Key | Value |
|---|---|
| user-101 | Ashan |
| user-102 | John |
| user-101 | Updated Ashan |
| user-103 | David |

The configured separator (`:`) separates the record key from its value.

**Consume records with keys:**

```powershell
docker exec -it kafka-broker /opt/kafka/bin/kafka-console-consumer.sh --bootstrap-server localhost:9092 --topic lab-events --from-beginning --property print.key=true --property key.separator=" | "
```

**Expected Output Format:**

```text
user-101 | Ashan
user-102 | John
user-101 | Updated Ashan
user-103 | David
```

**Observation:**

The message key and value are separate parts of a Kafka record.

The default producer partitioner uses the key to determine partition assignment when a key is present.

Records with the same key are generally assigned to the same partition, provided the topic's partition count and partitioning configuration remain unchanged.

## Core Concepts

### Producer

A Kafka client responsible for publishing records to Kafka topics.

### Consumer

A Kafka client responsible for retrieving records from Kafka topics.

### Record

The fundamental unit of data stored in Kafka. A record can contain a key, value, timestamp, headers, and other metadata.

### Message Key

An optional value used for partition assignment and logical grouping of records.

### Message Value

The actual payload associated with a Kafka record.

### Offset

A sequential position identifier assigned to a record within a particular partition.

### Consumer Position

The consumer's current reading position within a partition.

### Committed Offset

The offset position persisted for a consumer group, allowing consumers to resume processing after restarting.

## Engineering Questions

**1. Does Kafka require an active consumer before a producer can publish a record?**

No. Producers can publish records independently of consumers.

**2. Does Kafka delete records immediately after consumption?**

No. Record retention is managed independently of whether a consumer has read the record.

**3. What is the purpose of a message key?**

A key helps determine partition assignment and keeps related records associated with the same partition under consistent partitioning conditions.

**4. Does Kafka guarantee ordering across partitions?**

No. Ordering is guaranteed within an individual partition.

**5. What is the difference between consuming and committing an offset?**

Consuming means retrieving a record. Committing an offset means recording the consumer group's progress so that it can resume from an appropriate position later.

**6. Why is `--from-beginning` useful?**

It allows a consumer without a committed position to start reading from the earliest available records.

## Important Observations

- Producers and consumers operate independently.
- Kafka records remain available according to retention policies.
- Consumer starting positions depend on committed offsets and reset policies.
- Message keys influence partition assignment.
- Records assigned to the same partition maintain their partition order