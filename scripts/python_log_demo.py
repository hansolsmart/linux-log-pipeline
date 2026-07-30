import logging

logging.basicConfig(
    filename="/home/kanghansol/encore-linux-lab/logs/application.log",
    level=logging.INFO,
    format="%(levelname)s %(message)s"
)

log = logging.getLogger("demo")

log.info("application started")
log.error("sample error")
