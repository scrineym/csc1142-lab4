#!/bin/bash
# Stop and remove all Storm cluster containers, then restart fresh

echo "Stopping and removing Storm cluster containers..."
docker-compose down

echo "Removing any orphaned containers..."
docker rm -f storm-nimbus storm-supervisor storm-ui storm-zookeeper 2>/dev/null || true

echo "Starting fresh Storm cluster..."
docker-compose up -d

echo ""
echo "Cluster restarted! Waiting for services to be ready..."
sleep 5

echo ""
docker-compose ps
