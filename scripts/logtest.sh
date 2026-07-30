
#1. 윗줄에 셔뱅을 달아주세요.
#!/bin/bash

#output 폴더 하위에 shlog.log 파일을 생성하세요.
touch shlog.log

#1초에 한번씩 "health check!"라는 문장을 해당파일에 기록하세요.
sleep 1
echo "health check!" >>  ./output/sholg.log
sleep 1
echo "health check!" >>  ./output/sholg.log
sleep 1
echo "health check!" >>  ./output/sholg.log
#그걸 3번 수행하세요.
