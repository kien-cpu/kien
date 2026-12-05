---
name: core-dev-workflow
description: Quy trình lập trình cá nhân tinh gọn (Brainstorm -> Plan -> Root-Cause Debug -> Verify), thiết kế tương thích và không xung đột với bộ obra/superpowers gốc.
triggers: ["lập kế hoạch code", "debug lỗi", "kiểm tra trước khi xong", "quy trình phát triển"]
---

# Core Dev Workflow (Conflict-Safe)

## 4 chốt chặn chất lượng
1. **Chốt thiết kế trước khi code (`Brainstorm`):** Làm rõ đầu vào, đầu ra, luồng dữ liệu và các trường hợp biên trước khi tạo tệp.
2. **Chia bước nhỏ có thể kiểm chứng (`Plan`):** Mỗi bước triển khai đều gắn với một tiêu chí kiểm tra cụ thể.
3. **Điều tra tận gốc khi gặp lỗi (`Root-Cause Debug`):** Đọc kỹ thông báo lỗi, kiểm tra phiên bản, biến môi trường, xung đột cổng và luồng dữ liệu thực tế trước khi sửa — cấm vá triệu chứng mù quáng.
4. **Kiểm chứng thực tế trước khi báo xong (`Verify`):** Luôn chạy lệnh kiểm tra hoặc mô phỏng thực tế và đối chiếu kết quả đầu ra trước khi kết luận hoàn thành.
