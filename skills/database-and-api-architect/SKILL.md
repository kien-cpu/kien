---
name: database-and-api-architect
description: Thiết kế lược đồ cơ sở dữ liệu (MongoDB Schema / SQL 3NF), chiến lược đánh chỉ mục (indexing) và chuẩn hóa hợp đồng RESTful API trước khi viết mã backend.
triggers: ["thiết kế database", "mongodb schema", "sql 3nf", "rest api", "indexing", "erd"]
---

# Database & API Architect

## Quy tắc thiết kế
1. **Mô hình hóa dữ liệu:** Xác định rõ quan hệ nhúng (Embedding cho dữ liệu đọc cùng nhau, ít phình to) và tham chiếu (Referencing cho dữ liệu độc lập, tăng trưởng lớn như đơn hàng, lịch sử Serial/IMEI).
2. **Chiến lược Indexing:** Đánh chỉ mục bắt buộc cho các trường tìm kiếm thường xuyên (`serialNumber`, `imei`, `sku`, `email`, `status`, `createdAt`) và tạo unique index chống trùng lặp dữ liệu nghiệp vụ.
3. **Hợp đồng RESTful API:** Thống nhất cấu trúc phản hồi JSON (`{ success, data, message, meta }`), sử dụng đúng mã HTTP (`200`, `201`, `400`, `401`, `403`, `404`, `409`, `500`) và phân trang chuẩn (`page`, `limit`, `total`).
