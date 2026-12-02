#!/bin/sh
# Mục 4.1.3 – PostgreSQL bằng image có sẵn.
# Chạy lại nhiều lần không lỗi: xóa container cũ cùng tên trước khi chạy.
# Dữ liệu nằm trong volume pgdata-tk nên không mất khi xóa container.

docker rm -f pg-tim-kiem >/dev/null 2>&1 || true

docker run -d \
  --name pg-tim-kiem \
  --restart unless-stopped \
  --memory 256m \
  -e POSTGRES_DB=timkiem \
  -e POSTGRES_USER=tk \
  -e POSTGRES_PASSWORD=tk2026 \
  -p 5436:5432 \
  -v pgdata-tk:/var/lib/postgresql/data \
  postgres:16-alpine
