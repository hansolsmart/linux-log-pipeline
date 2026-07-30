#!/bin/bash

LIMIT=40
EMAIL="solsmart95@gmail.com"

CPU=$(LC_ALL=C top -bn1 | awk '/Cpu/ {printf "%.0f", 100-$8}')
MEM=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
DISK=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "CPU: ${CPU}%"
echo "MEM: ${MEM}%"
echo "DISK: ${DISK}%"

WARNING=""

if [ "$CPU" -gt "$LIMIT" ]; then
    WARNING="${WARNING}경고: CPU 사용량이 ${CPU}%입니다.\n"
fi

if [ "$MEM" -gt "$LIMIT" ]; then
    WARNING="${WARNING}경고: 메모리 사용량이 ${MEM}%입니다.\n"
fi

if [ "$DISK" -gt "$LIMIT" ]; then
    WARNING="${WARNING}경고: 디스크 사용량이 ${DISK}%입니다.\n"
fi

if [ -n "$WARNING" ]; then
    echo -e "$WARNING"
    echo -e "$WARNING" | mail -s "[서버 경고] 사용량 40% 초과" "$EMAIL"
    echo "경고 이메일을 전송했습니다."
else
    echo "모든 사용량이 정상 범위입니다."
fi
