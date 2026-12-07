# DE E-commerce – PostgreSQL với Docker Compose

## 1. Khởi động
```bash
docker compose up -d      # hoặc: docker-compose up -d
docker compose ps         # chờ trạng thái healthy
```

## 2. Kết nối DBeaver
New Connection → PostgreSQL:
- Host: `localhost` | Port: `5432` | Database: `ecommerce`
- User: `de_user` | Password: `de_password`
(Lần đầu DBeaver sẽ hỏi tải driver → Download.)

## 3. Kiểm tra database active (chạy trong DBeaver SQL Editor, Alt+X)
```sql
SELECT version();
SELECT current_database();
```
Kết quả mong đợi: `PostgreSQL 16.x ...` và `ecommerce`.

Hoặc qua terminal:
```bash
docker exec -it de_postgres psql -U de_user -d ecommerce -f /dev/stdin < 01_create_oltp.sql
```

## 4. Dừng / xóa
```bash
docker compose down        # giữ dữ liệu
docker compose down -v     # xóa cả dữ liệu
```
