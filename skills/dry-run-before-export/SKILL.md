---
name: dry-run-before-export
description: Bắt buộc chạy thử nghiệm (dry-run), kiểm tra cú pháp thực tế, đối chiếu khớp 100% API Express-Frontend và lỗi CORS/DOM trước khi xuất hoặc tạo các tệp tin mã nguồn.
triggers: ["xuất file", "tạo file hoàn chỉnh", "kiểm tra trước khi xuất", "dry run"]
---

# Dry-Run Before Export

## Quy trình kiểm tra trước bàn giao
1. **Kiểm tra cú pháp & Tham chiếu:** Rà soát toàn bộ biến, hàm, thẻ đóng HTML/JSX và lệnh import để đảm bảo không có lỗi `ReferenceError` hay `SyntaxError`.
2. **Đối chiếu khớp API Backend - Frontend:** Xác nhận URL endpoint, phương thức HTTP (`GET/POST/PUT/DELETE`), tên trường payload và cấu trúc JSON trả về khớp 100% giữa giao diện và server.
3. **Kiểm tra môi trường chạy:** Xác nhận cấu hình CORS, biến môi trường `.env`, cổng kết nối (port) và mã hóa UTF-8 hoạt động trơn tru trên Windows PowerShell lẫn Linux.
