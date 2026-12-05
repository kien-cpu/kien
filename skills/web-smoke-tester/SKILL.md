---
name: web-smoke-tester
description: Tạo kịch bản kiểm thử hoạt động cơ bản (smoke test) và kiểm tra logic nghiệp vụ cốt lõi (tồn kho, Serial/IMEI, tính tiền, chặn luồng sai trình tự) cho ứng dụng web.
triggers: ["smoke test", "kiểm thử web", "test luồng", "kiểm tra nghiệp vụ"]
---

# Web Smoke Tester

## Hai lớp kiểm thử bắt buộc
1. **Lớp bề mặt kỹ thuật:** Kiểm tra tải trang không lỗi console, đăng nhập/đăng xuất, chặn truy cập trái phép theo vai trò (RBAC), các thao tác CRUD cơ bản và gọi API thành công.
2. **Lớp logic nghiệp vụ sống còn:**
   - **Biến đổi tồn kho & Serial/IMEI:** Nhập hàng phải tăng tồn và tạo đúng số lượng mã Serial; bán hàng/RMA phải khóa hoặc trừ đúng mã đã chọn, cấm bán trùng mã đã xuất.
   - **Tính toán tiền tệ:** Kiểm tra tổng tiền hàng, chiết khấu, mã giảm giá và tiền thối lại khớp tuyệt đối.
   - **Chặn luồng sai trình tự:** Cấm chốt ca khi còn đơn treo hoặc cấm sửa phiếu đã khóa sổ.
