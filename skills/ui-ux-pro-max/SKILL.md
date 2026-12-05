---
name: ui-ux-pro-max
description: Thiết kế giao diện web và ứng dụng hiện đại theo chuẩn UI/UX Pro Max (Bento Grid, Glassmorphism, Dark Mode, Minimalism), tích hợp bảng phối màu theo ngành, cặp Google Fonts, thanh vuốt ngang (snap-x) và thanh điều hướng gộp nhóm phân hệ.
triggers: ["thiết kế giao diện", "dashboard", "landing page", "storefront", "tailwind", "bento grid", "ui/ux"]
exclude_triggers: ["sửa ảnh thật", "retouch ảnh", "chỉnh khuôn mặt"]
---

# UI UX Pro Max (Unified Edition)

## Nguyên tắc cốt lõi
1. **Chọn 1 phong cách chủ đạo:**
   - **High-Contrast Dark / Bento Grid (SaaS, ERP, Tech):** Nền `#090D16`, thẻ `#111827`, viền `border-slate-800`, lưới `grid-cols-12` bất đối xứng.
   - **Soft Glassmorphism (Lifestyle, Boutique):** Kính mờ `bg-white/70 backdrop-blur-md border-white/40`, bo góc `rounded-2xl`.
   - **Clean Editorial Minimalism (E-commerce, Fintech):** Nền `#FAFAFA` / `#FFFFFF`, chữ tương phản cao `#0F172A`.
2. **Cân bằng màu 60-30-10 & Kiểu chữ:**
   - 60% nền trung tính, 30% bề mặt/chữ phụ, 10% nút hành động chính (CTA) và trạng thái ngữ nghĩa.
   - Font chuẩn: `Plus Jakarta Sans` (Tiêu đề) + `Inter` (Nội dung) + `JetBrains Mono` (`tabular-nums` cho giá tiền, KPI, Serial/IMEI).
3. **Thành phần điều hướng & Vuốt ngang đa thiết bị:**
   - **Gộp nhóm menu:** Gom các tính năng cùng nghiệp vụ vào nhóm thả xuống hoặc phân mục rõ ràng, tránh dàn trải quá 6-7 mục gốc trên thanh điều hướng.
   - **Thanh vuốt ngang (Horizontal Swipe Bar):** Dùng `flex overflow-x-auto snap-x snap-mandatory gap-3 pb-2` kết hợp `shrink-0 snap-start` cho thẻ KPI/bộ lọc trên mobile, kèm hỗ trợ kéo chuột mượt trên desktop và ẩn thanh cuộn thô.
4. **Quy tắc Trợ năng (Accessibility):**
   - Tỷ lệ tương phản chữ tối thiểu `4.5:1`, chiều cao nút bấm tối thiểu `h-10` (`40px`), đầy đủ `:hover` và `:focus-visible`, bọc bảng rộng trong `overflow-x-auto`.
