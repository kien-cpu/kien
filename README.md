# AI Workflow Skills (Cross-Agent & Conflict-Safe Edition)

Bộ quy chuẩn kỹ năng (Skills) được tinh gọn, chuẩn hóa theo định dạng `SKILL.md` mở và thiết kế kiến trúc **không xung đột** để chạy đồng thời trên nhiều công cụ AI khác nhau:
* **Claude Code / Gemini CLI** (`~/.claude/skills/` hoặc import trực tiếp)
* **Cursor IDE** (`.cursor/rules/` thông qua script đồng bộ)
* **Cline / Roo Code / Windsurf** (`.clinerules/` hoặc thư mục rules dự án)
* **GitHub Copilot** (`.github/copilot-instructions.md`)

## Nguyên tắc chống xung đột (Conflict-Safe Architecture)
1. **Tiền tố định danh rõ ràng (`my-` / namespace riêng):** Toàn bộ skill đều dùng frontmatter chuẩn (`name`, `description`, `triggers`, `exclude_triggers`) giúp ngăn việc tự động kích hoạt đè lên các gói plugin có sẵn như `obra/superpowers` hay rule mặc định của IDE.
2. **Đơn nhiệm & Ranh giới cứng:** Mỗi skill chỉ giữ đúng 1 phạm vi trách nhiệm, không trùng lặp quy tắc giữa UI thẩm mỹ và UI kỹ thuật.
3. **Đồng bộ một nguồn duy nhất (Single Source of Truth):** Sửa ở thư mục `skills/`, chạy `scripts/sync-agents.ps1` (Windows) hoặc `scripts/sync-agents.sh` (macOS/Linux) để tự động xuất bản tương thích sang mọi AI client mà không làm ghi đè file cấu hình cá nhân của từng công cụ.

## Danh sách Skill cốt lõi
1. `ui-ux-pro-max`: Thiết kế giao diện web chuẩn thẩm mỹ cao (Bento Grid, Glassmorphism, Dark Mode), bảng màu theo ngành, cặp Google Fonts, thanh vuốt ngang (`snap-x`) và gộp nhóm menu.
2. `ai-gateway-and-stream-architect`: Kiến trúc proxy đa mô hình (Anthropic/OpenAI/Gemini), phục hồi luồng SSE, chống lặp đoạn nối tiếp, chuyển đổi JSON Schema và kiểm thử 3 tầng.
3. `database-and-api-architect`: Thiết kế lược đồ MongoDB/SQL 3NF, đánh chỉ mục và chuẩn hóa hợp đồng RESTful API.
4. `security-and-auth-auditor`: Kiểm toán phân quyền RBAC, JWT/Session, chống IDOR và NoSQL/SQL Injection.
5. `dry-run-before-export`: Chạy thử cú pháp thực tế, đối chiếu khớp API Express–Frontend và lỗi DOM/CORS trước khi xuất tệp.
6. `web-smoke-tester`: Kiểm thử kỹ thuật (tải trang, RBAC, CRUD) và kiểm thử logic nghiệp vụ (biến đổi tồn kho, Serial/IMEI, tính tiền).
7. `tech-doc-and-diagram-writer`: Viết tài liệu kỹ thuật, `README.md` và vẽ sơ đồ Mermaid chuẩn xác.
8. `wikiproject-ai-cleanup-editor`: Rà soát và loại bỏ dấu vết văn phong AI (tiếng Việt & tiếng Anh).
9. `surgical-image-retoucher`: Chỉnh sửa ảnh trực tiếp nhưng khóa chặt chủ thể và khuôn mặt gốc.
10. `core-dev-workflow`: Quy trình lập trình tinh gọn (Brainstorm -> Plan -> Debug gốc rễ -> Verify trước khi xong), tương thích và không đè lên `obra/superpowers`.
