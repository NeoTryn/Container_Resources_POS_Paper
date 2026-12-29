#!/bin/sh
set -eu

DURATION="${DURATION:-5}"
echo "=== CPU-Throttling Demo (2 Worker fuer ${DURATION}s) ==="
( while :; do :; done ) &
P1=$!
( while :; do :; done ) &
P2=$!

sleep "$DURATION"
echo "--- /sys/fs/cgroup/cpu.stat ---"
cat /sys/fs/cgroup/cpu.stat 2>/dev/null || echo "cpu.stat nicht verfuegbar"

kill "$P1" "$P2" 2>/dev/null || true
wait "$P1" "$P2" 2>/dev/null || true
