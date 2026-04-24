# Multi-language Docker Multistage Assignment

โปรเจ็คนี้เป็นงานตัวอย่าง 7 ภาษา โดยทำให้แต่ละภาษาทำงานแบบเดียวกันตาม requirement ในชั้นเรียน

- `javascript/`
- `go/`
- `rust/`
- `java/`
- `php/`
- `csharp/`
- `dart/`

---

## Requirement ข้อ 1: Multistage

1. **Event-driven (รันตลอดเวลา)**  
   ทุก service เป็น HTTP server ที่รันต่อเนื่องจนกว่าจะ stop container

2. **รับ `GET /` แล้ว return JSON**  
   ทุก service มี endpoint `GET /` และตอบกลับเป็น JSON

3. **JSON มี config จาก environment variables**  
   response จะมีโครงสร้าง:

   ```json
   {
     "service": "<language>",
     "status": "ok",
     "config": {
       "database_url": "<DATABASE_URI>",
       "redis_endpoint": "<REDIS_ENDPOINT>"
     }
   }
   ```

4. **Dockerfile แบบ Multi-stage**  
   แต่ละภาษาใช้ `Dockerfile` แบบ multi-stage แยก build stage และ runtime stage

5. **(Optional) Live reload**  
   มีการเตรียมแนวทางไว้ในบางภาษา (เช่น JavaScript มี `nodemon` ใน script `dev`)

---

## Requirement ข้อ 2: Bash Automation

แต่ละภาษามีไฟล์ `script.bash` ทำงานตาม flow:

1. `Lint`
2. `Test`
3. `Build & Publish` (build container image local)
4. `Deploy` (`docker run`)

ไฟล์ script อยู่ที่:

- `javascript/script.bash`
- `go/script.bash`
- `rust/script.bash`
- `java/script.bash`
- `php/script.bash`
- `csharp/script.bash`
- `dart/script.bash`

---

## 1.วิธีรัน

### 1) รันรวมด้วย Docker Compose

รัน service ค่าเริ่มต้น:

```bash
docker compose up --build -d
```

รันรวม `rust` ด้วย (เพราะตั้งไว้ใน profile `optional`):

```bash
docker compose --profile optional up --build -d
```

### 2) ตรวจสถานะ container

```bash
docker compose ps
```

### 3) ปิดทั้งหมด

```bash
docker compose down
```

---

## วิธีทดสอบ (Test Plan)

### A) Functional test: endpoint ทุกภาษา

ยิงแต่ละพอร์ต:

- Rust: `curl -s http://localhost:8081`
- Go: `curl -s http://localhost:8082`
- JavaScript: `curl -s http://localhost:8083`
- Java: `curl -s http://localhost:8084`
- PHP: `curl -s http://localhost:8085`
- C#: `curl -s http://localhost:8086`
- Dart: `curl -s http://localhost:8087`

ควรได้ JSON ที่มี:

- `status = "ok"`
- `config.database_url`
- `config.redis_endpoint`

ทดสอบรวดเดียว:

```bash
for p in 8081 8082 8083 8084 8085 8086 8087; do
  echo "---- :$p ----"
  curl -s "http://localhost:$p"
  echo
done
```
---

## 2.Environment variable test

1. แก้ค่าใน `.env` เช่น:

   ```env
   DATABASE_URI=postgres://new-db
   REDIS_ENDPOINT=redis://new-redis
   ```

2. รันใหม่:

   ```bash
   docker compose --profile optional up --build -d
   ```

3. `curl` ซ้ำทุกพอร์ต และตรวจว่า `config.database_url` / `config.redis_endpoint` เปลี่ยนตาม

### C) Log/Debug test

ดู log ราย service:

```bash
docker compose logs -f java
docker compose logs -f csharp
docker compose logs -f rust
```

---

## 3.ข้อมูล Runtime / Package manager / Dependency file

ดูรายละเอียดรายภาษาใน `README.md` ของแต่ละโฟลเดอร์:

- [`javascript/README.md`](javascript/README.md)
- [`go/README.md`](go/README.md)
- [`rust/README.md`](rust/README.md)
- [`java/README.md`](java/README.md)
- [`php/README.md`](php/README.md)
- [`csharp/README.md`](csharp/README.md)
- [`dart/README.md`](dart/README.md)

---

## 4.รูปภาพ Dockerfile (แต่ละภาษา)

- JavaScript: [`javascript/docs/dockerfile-diagram.png`](javascript/docs/dockerfile-diagram.png)
- Go: [`go/docs/dockerfile-diagram.png`](go/docs/dockerfile-diagram.png)
- Rust: [`rust/docs/dockerfile-diagram.png`](rust/docs/dockerfile-diagram.png)
- Java: [`java/docs/dockerfile-diagram.png`](java/docs/dockerfile-diagram.png)
- PHP: [`php/docs/dockerfile-diagram.png`](php/docs/dockerfile-diagram.png)
- C#: [`csharp/docs/dockerfile-diagram.png`](csharp/docs/dockerfile-diagram.png)
- Dart: [`dart/docs/dockerfile-diagram.png`](dart/docs/dockerfile-diagram.png)

## 5.รูปภาพ Script (`script.bash`) (แต่ละภาษา)

- JavaScript: [`javascript/docs/script-diagram.png`](javascript/docs/script-diagram.png)
- Go: [`go/docs/script-diagram.png`](go/docs/script-diagram.png)
- Rust: [`rust/docs/script-diagram.png`](rust/docs/script-diagram.png)
- Java: [`java/docs/script-diagram.png`](java/docs/script-diagram.png)
- PHP: [`php/docs/script-diagram.png`](php/docs/script-diagram.png)
- C#: [`csharp/docs/script-diagram.png`](csharp/docs/script-diagram.png)
- Dart: [`dart/docs/script-diagram.png`](dart/docs/script-diagram.png)

## 6.Architecture Diagram (แต่ละภาษา)

- JavaScript: [`javascript/docs/architecture-diagram.png`](javascript/docs/architecture-diagram.png)
- Go: [`go/docs/architecture-diagram.png`](go/docs/architecture-diagram.png)
- Rust: [`rust/docs/architecture-diagram.png`](rust/docs/architecture-diagram.png)
- Java: [`java/docs/architecture-diagram.png`](java/docs/architecture-diagram.png)
- PHP: [`php/docs/architecture-diagram.png`](php/docs/architecture-diagram.png)
- C#: [`csharp/docs/architecture-diagram.png`](csharp/docs/architecture-diagram.png)
- Dart: [`dart/docs/architecture-diagram.png`](dart/docs/architecture-diagram.png)

---