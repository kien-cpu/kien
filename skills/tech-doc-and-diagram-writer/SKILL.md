---
name: tech-doc-and-diagram-writer
description: Viết tài liệu kỹ thuật, tệp README.md chuẩn chỉnh, đặc tả hệ thống và vẽ sơ đồ luồng nghiệp vụ hoặc kiến trúc bằng cú pháp Mermaid.
triggers: ["viết readme", "tài liệu kỹ thuật", "vẽ sơ đồ", "mermaid", "erd", "sequence diagram"]
---

# Tech Doc & Diagram Writer

## Quy chuẩn trình bày
1. **Cấu trúc README.md thực dụng:** Tổng quan kiến trúc, yêu cầu môi trường, hướng dẫn cài đặt từng bước (kèm lệnh PowerShell/Bash chạy được ngay), cấu trúc thư mục và danh sách biến môi trường mẫu.
2. **Sơ đồ Mermaid chuẩn cú pháp:** Sử dụng `flowchart TD`, `sequenceDiagram`, `erDiagram` hoặc `stateDiagram-v2`; đặt nhãn tiếng Việt có dấu trong dấu ngoặc kép `"..."` để tránh lỗi phân tích cú pháp của trình render Mermaid.
