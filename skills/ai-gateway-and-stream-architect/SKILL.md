---
name: ai-gateway-and-stream-architect
description: Thiết kế kiến trúc AI API Gateway đa mô hình (Anthropic Messages, OpenAI Chat/Responses, Google Gemini), phục hồi luồng SSE ngắt quãng, chống lặp đoạn nối tiếp, chuyển đổi JSON Schema công cụ và tổ chức kiểm thử 3 tầng.
triggers: ["ai gateway", "proxy llm", "sse stream", "chuyển đổi api", "tool schema", "fallback model"]
exclude_triggers: ["giao diện web", "crud thông thường"]
---

# AI Gateway & Stream Architect

## Quy tắc kiến trúc
1. **Tách lớp Ports & Adapters:** Giữ tầng HTTP (`api/`), tầng định tuyến/fallback (`application/`) và tầng chuyển đổi giao thức (`core/`) độc lập hoàn toàn. Nâng cấp theo nguyên tắc không xâm lấn, không phá vỡ máy trạng thái gốc đang chạy ổn định.
2. **Chuẩn hóa Trung gian & Schema:**
   - Tách riêng khối suy luận (`<think>` hoặc `reasoning_content`) khỏi văn bản trả lời cuối.
   - Làm phẳng JSON Schema công cụ (lược bỏ `anyOf`, `oneOf`, `additionalProperties` khi gọi sang Gemini hoặc endpoint nhẹ) để tránh lỗi `400 Bad Request`.
3. **Phục hồi luồng SSE & Chống trùng lặp:**
   - Khi luồng bị ngắt do chạm trần `max_tokens`, giữ kết nối SSE với client và tự động gửi yêu cầu nối tiếp (giới hạn tối đa 2-3 lần lặp).
   - So khớp phần đuôi văn bản đã phát với phần đầu luồng mới để cắt bỏ các dòng lặp lại trước khi đẩy frame tiếp theo.
4. **Kiểm thử 3 tầng:** `prereq` (kiểm tra key/kết nối nhanh) -> `product` (test tool call, stream, fallback) -> `e2e` (vòng đời phiên và dọn dẹp dữ liệu).
