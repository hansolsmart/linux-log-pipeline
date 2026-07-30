#!/bin/bash

echo "$(date -Iseconds)" \
>> "$HOME/encore-linux-lab/logs/heartbeat.log" \
2>> "$HOME/encore-linux-lab/logs/heartbeat.err.log"
