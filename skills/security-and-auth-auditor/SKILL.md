---
name: security-and-auth-auditor
description: Rà soát lỗ hổng bảo mật, kiểm toán phân quyền theo vai trò (RBAC), luồng xác thực (JWT/Session) và an toàn dữ liệu đầu vào cho ứng dụng backend Node.js/Express và MongoDB/SQL.
triggers: ["kiểm tra bảo mật", "audit", "rbac", "jwt", "idor", "injection", "phân quyền"]
---

# Security & Auth Auditor

## Danh mục kiểm toán bắt buộc
1. **Xác thực & Phân quyền (AuthN/AuthZ):** Kiểm tra mọi route nhạy cảm đều đi qua middleware xác thực và kiểm tra đúng vai trò (ví dụ: Thu ngân không được gọi API chốt kỳ kế toán hoặc sửa giá vốn).
2. **Chống leo thang đặc quyền (IDOR):** Luôn kiểm tra quyền sở hữu tài nguyên hoặc chi nhánh theo `req.user` thay vì tin tưởng ID truyền từ body/params.
3. **Làm sạch dữ liệu đầu vào:** Chống NoSQL Injection (lọc bỏ toán tử `$gt`, `$ne`, `$where` từ `req.body`/`req.query`), kiểm tra kiểu dữ liệu nghiêm ngặt và không trả về `passwordHash` hay stack trace lỗi nội bộ ra response.
