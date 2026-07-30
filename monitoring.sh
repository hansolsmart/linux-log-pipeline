#!/bin/bash

echo "CPU: $(top -bn1 | awk '/Cpu\(s\)/ {print 100-$8"%"}')"
echo "MEM: $(free -h | awk '/Mem:/ {print $3" / "$2}')"
echo "DISK: $(df -h / | awk 'NR==2 {print $3" / "$2" ("$5")"}')"
