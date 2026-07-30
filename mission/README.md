# Linux Log Pipeline

## 1. 프로젝트 소개

이 프로젝트는 Linux(Ubuntu) 환경에서 IT 서비스 로그를 생성하고, Cron을 이용하여 자동 실행하며, Logrotate를 이용해 로그를 회전 및 압축하고, 회전된 로그를 날짜별 Archive 폴더로 이동하여 관리하는 프로젝트입니다.

프로젝트 경로:

```text
/home/kanghansol/encore-linux-lab
```

---

## 2. 동작 흐름

```text
Python / Shell 로그 생성 프로그램 실행
→ IT 서비스 로그 생성
→ Cron이 1분마다 자동 실행
→ application.log에 로그 추가
→ Logrotate가 로그 회전 및 압축
→ Archive 폴더에 날짜별 로그 저장
```

---

## 3. 폴더 구성

```text
/home/kanghansol/encore-linux-lab/
├── mission/
│   ├── it_log_generator.py
│   ├── it_log_generator.sh
│   └── README.md
├── logs/
│   ├── application.log
│   └── archive/
│       └── 2026-07-30/
│           └── it_application.log-20260730.gz
└── .gitignore
```

---

## 4. 주요 파일

### `mission/it_log_generator.py`

Python logging 모듈을 이용하여 IT 서비스 로그를 생성합니다.

생성 로그

- INFO : 정상 요청
- WARNING : CPU 사용률 경고
- ERROR : 응답 지연

---

### `mission/it_log_generator.sh`

Shell Script로 IT 서비스 로그를 생성합니다.

로그 생성 예시

```text
INFO 2026-07-30T17:45:01 service=api-server status=success
WARNING 2026-07-30T17:46:01 cpu_usage=85
ERROR 2026-07-30T17:47:01 response_ms=432
```

---

### `logs/application.log`

Cron이 실행될 때마다 로그가 누적됩니다.

확인

```bash
tail -f logs/application.log
```

---

## 5. Logrotate 설정

회전 조건

- daily
- rotate 3
- compress
- missingok
- notifempty
- create

회전 후

```text
application.log
application.log-20260730.gz
```

Archive 이동 후

```text
archive/
└── 2026-07-30/
    └── it_application.log-20260730.gz
```

---

## 6. 수동 실행

Python

```bash
python3 mission/it_log_generator.py
```

Shell

```bash
bash mission/it_log_generator.sh
```

로그 확인

```bash
tail -n 10 logs/application.log
```

---

## 7. Cron 자동 실행

현재 사용자 crontab

```cron
* * * * * /usr/bin/python3 /home/kanghansol/encore-linux-lab/mission/it_log_generator.py >> /home/kanghansol/encore-linux-lab/logs/application.log 2>&1
```

확인

```bash
crontab -l
```

cron 시작

```bash
sudo service cron start
```

상태 확인

```bash
sudo service cron status
```

---

## 8. Logrotate 실행

설정 확인

```bash
logrotate -d /etc/logrotate.d/it_pipeline
```

강제 회전

```bash
sudo logrotate -f /etc/logrotate.d/it_pipeline
```

회전 확인

```bash
ls -l logs/application.log*
```

---

## 9. Archive 확인

날짜별 보관 폴더 확인

```bash
ls -R ~/encore-linux-lab/archive
```

예상 결과

```text
archive/
└── 2026-07-30/
    └── it_application.log-20260730.gz
```

---

## 10. 오류 확인

Cron 확인

```bash
sudo service cron status
```

Cron 등록 확인

```bash
crontab -l
```

로그 확인

```bash
tail -n 20 logs/application.log
```

---

## 11. 주의 사항

- Cron은 절대경로를 사용하는 것이 안전합니다.
- Logrotate는 설정 파일(.conf)의 옵션에 따라 로그를 회전합니다.
- rotate 3은 최근 3개의 회전 로그만 유지합니다.
- 회전된 로그는 Archive 폴더로 이동하여 장기 보관합니다.

---

## 12. 현재 구현 상태

- [x] Python 로그 생성
- [x] Shell 로그 생성
- [x] Cron 자동 실행
- [x] Logrotate 적용
- [x] 로그 압축
- [x] 회전 로그 Archive 저장
- [x] GitHub 프로젝트 관리
- [ ] Google Drive 자동 백업