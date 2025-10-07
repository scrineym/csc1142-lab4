# Apache Storm Docker Cluster

A simple Apache Storm cluster setup using Docker Compose with the official Storm image, including built-in storm-starter examples like WordCount.

## Components

- **Zookeeper**: Coordination service
- **Nimbus**: Master node (distributes code and assigns tasks)
- **Supervisor**: Worker node (executes tasks)
- **UI**: Web interface for monitoring (accessible at http://localhost:8081)

## Prerequisites

- Docker
- Docker Compose

## Getting Started

### 1. Build and Start the Cluster

```bash
docker-compose up -d
```

This will:
- Pull the official Storm 2.6.0 Docker image
- Download the storm-starter examples JAR from Maven Central
- Start Zookeeper, Nimbus, Supervisor, and UI containers

### 2. Verify the Cluster is Running

**Option 1: Using the helper script**
```bash
./verify-cluster.sh
```

This will check container status, Zookeeper, Nimbus, and provide the Storm UI URL.

**Option 2: Manual verification**
```bash
docker-compose ps
```

All services should be "Up". You can also access the Storm UI at: http://localhost:8081

### 3. Submit the WordCount Topology

The WordCount topology reads random sentences, splits them into words, and counts each word's occurrences.

**Submit the topology:**
```bash
docker exec -it storm-nimbus storm jar /storm-starter.jar org.apache.storm.starter.WordCountTopology wordcount
```

You should see output indicating the topology was successfully submitted. The topology name is `wordcount`.

### 4. View the Results

There are several ways to monitor and view the WordCount results:

#### A. Storm Web UI (Recommended)
1. Open http://localhost:8081 in your browser
2. You'll see the `wordcount` topology listed with status "ACTIVE"
3. Click on the topology name to see:
   - **Topology visualization**: Shows spouts and bolts
   - **Topology stats**: Emitted tuples, transferred tuples, etc.
   - **Spouts**: `spout` component generating sentences
   - **Bolts**: `split` (splits sentences) and `count` (counts words)
4. Click on the `count` bolt to see detailed statistics
5. Scroll down to see the executor details and logs

#### B. View Word Counts Script (Recommended for CLI)
Use the helper script to extract and display word counts from the worker logs:

```bash
./view-wordcount-logs.sh
```

This will show the latest word counts in a clean format:
```
the: 142
cow: 89
jumped: 45
...
```

The script automatically finds the correct worker log file and extracts the word count data.

#### C. Check Topology Status
View all running topologies:
```bash
docker exec -it storm-nimbus storm list
```

Get detailed topology information:
```bash
docker exec -it storm-nimbus storm topology-info wordcount
```

### 5. Stop the Topology

When you're done, kill the topology:

```bash
docker exec -it storm-nimbus storm kill wordcount
```

The topology will shut down gracefully (may take 30 seconds). Verify it's stopped:
```bash
docker exec -it storm-nimbus storm list
```

## Other Available Examples

The storm-starter JAR includes many other topologies:

```bash
# Exclamation topology (adds exclamation marks to words)
docker exec -it storm-nimbus storm jar /storm-starter.jar org.apache.storm.starter.ExclamationTopology exclamation

# Rolling Top Words
docker exec -it storm-nimbus storm jar /storm-starter.jar org.apache.storm.starter.RollingTopWords rolling-topwords
```

## Helper Scripts

This project includes several helper scripts to simplify cluster management:

### restart-cluster.sh
Completely restart the cluster by removing all containers and starting fresh:
```bash
./restart-cluster.sh
```

This script will:
- Stop all Storm containers
- Remove them completely
- Start a fresh cluster
- Display the status of all services

### verify-cluster.sh
Check the health and status of your Storm cluster:
```bash
./verify-cluster.sh
```

Shows:
- Container status
- Zookeeper status
- Nimbus version
- Active topologies
- Storm UI access link
- Cluster summary via API

### view-wordcount-logs.sh
Extract and display word counts from the WordCount topology:
```bash
./view-wordcount-logs.sh
```

Automatically locates worker logs and displays word counts in a readable format.

## Useful Commands

### View running topologies
```bash
docker exec -it storm-nimbus storm list
```

### View cluster configuration
```bash
docker exec -it storm-nimbus storm admin config
```

### Access Nimbus shell
```bash
docker exec -it storm-nimbus bash
```

## Shutdown the Cluster

```bash
docker-compose down
```

Or use the restart script to do a complete cleanup and restart:
```bash
./restart-cluster.sh
```

## Troubleshooting

- If containers fail to start, check logs: `docker-compose logs [service-name]`
- Ensure ports 2181, 6627, 8080, and 8081 are not in use
- Give the cluster 30-60 seconds to fully initialize before submitting topologies
