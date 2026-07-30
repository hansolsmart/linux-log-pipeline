#!/bin/bash

LOG_DIR="$HOME/encore-linux-lab/logs"
LOG_FILE="$LOG_DIR/it_application.log"

# 로그 폴더가 없으면 생성
mkdir -p "$LOG_DIR"

# 현재 시간과 임의의 IT 서비스 상태 생성
NOW="$(date -Iseconds)"
RESPONSE_MS=$((RANDOM % 451 + 50))
CPU_USAGE=$((RANDOM % 81 + 10))
REQUEST_ID="REQ-$(date +%H%M%S)"

# 정상 요청 로그
echo "INFO $NOW service=api-server request_id=$REQUEST_ID status=success response_ms=$RESPONSE_MS" \
>> "$LOG_FILE"

# CPU 사용량이 80 이상이면 경고 로그 추가
if [ "$CPU_USAGE" -ge 80 ]; then
    echo "WARNING $NOW service=api-server cpu_usage=$CPU_USAGE threshold=80" \
    >> "$LOG_FILE"
fi

# 응답 시간이 400ms 이상이면 오류 로그 추가
if [ "$RESPONSE_MS" -ge 400 ]; then
    echo "ERROR $NOW service=api-server request_id=$REQUEST_ID status=slow_response response_ms=$RESPONSE_MS" \
    >> "$LOG_FILE"
fi
