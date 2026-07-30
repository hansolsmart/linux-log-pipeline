echo "=== 메모리 ==="
free -h
echo "=== 디스크 ==="
df -h
echo "=== CPU ==="
top -bn1 | head
