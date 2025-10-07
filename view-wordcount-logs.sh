#!/bin/bash
# View WordCount topology logs

echo "Looking for WordCount topology worker logs..."
echo ""

# Find the wordcount topology directory
TOPOLOGY_DIR=$(docker exec storm-supervisor bash -c "ls -d /logs/workers-artifacts/wordcount-* 2>/dev/null" | head -1)

if [ -z "$TOPOLOGY_DIR" ]; then
    echo "WordCount topology not found. Is it running?"
    echo "Check with: docker exec -it storm-nimbus storm list"
    exit 1
fi

echo "Found topology at: $TOPOLOGY_DIR"

# Find a worker port directory
WORKER_DIR=$(docker exec storm-supervisor bash -c "ls -d $TOPOLOGY_DIR/6* 2>/dev/null" | head -1)

if [ -z "$WORKER_DIR" ]; then
    echo "No worker logs found yet."
    exit 1
fi

echo "Found worker logs at: $WORKER_DIR"
echo ""
echo "Latest word counts (format: word: count):"
echo "----------------------------------------"
docker exec storm-supervisor tail -50 "$WORKER_DIR/worker.log" | \
    grep "componentId=count stream=default values=" | \
    sed 's/.*values=\[\([^,]*\), \([0-9]*\)\].*/\1: \2/' | \
    tail -20

echo ""
echo "To follow in real-time, run:"
echo "docker exec storm-supervisor tail -f $WORKER_DIR/worker.log | grep 'componentId=count stream=default values='"
