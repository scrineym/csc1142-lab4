#!/bin/bash

echo "=== Checking Container Status ==="
docker-compose ps

echo -e "\n=== Checking Zookeeper ==="
docker exec storm-zookeeper zkServer.sh status 2>/dev/null || echo "Zookeeper check failed"

echo -e "\n=== Checking Nimbus ==="
docker exec storm-nimbus storm version

echo -e "\n=== Checking Active Topologies ==="
docker exec storm-nimbus storm list

echo -e "\n=== Storm UI ==="
echo "Access Storm UI at: http://localhost:8081"

echo -e "\n=== Cluster Summary ==="
curl -s http://localhost:8081/api/v1/cluster/summary | python3 -m json.tool 2>/dev/null || echo "UI not ready yet"
