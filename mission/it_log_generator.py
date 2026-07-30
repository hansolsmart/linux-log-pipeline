import logging
import random
from datetime import datetime

LOG_FILE = "/home/kanghansol/encore-linux-lab/logs/it_application.log"

logging.basicConfig(
    filename=LOG_FILE,
    level=logging.INFO,
    format="%(levelname)s %(asctime)s %(message)s",
)

logger = logging.getLogger("it-service")

request_id = f"REQ-{datetime.now().strftime('%H%M%S')}"
response_ms = random.randint(50, 500)
cpu_usage = random.randint(20, 95)

# 정상 요청 로그
logger.info(
    "service=api-server request_id=%s status=success response_ms=%d",
    request_id,
    response_ms,
)

# CPU 사용량이 높으면 경고 로그
if cpu_usage >= 80:
    logger.warning(
        "service=api-server cpu_usage=%d threshold=80",
        cpu_usage,
    )

# 응답 시간이 느리면 오류 로그
if response_ms >= 400:
    logger.error(
        "service=api-server request_id=%s status=slow_response response_ms=%d",
        request_id,
        response_ms,
    )
