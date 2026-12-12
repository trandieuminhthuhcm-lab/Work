---
name: dich-reel-instagram
description: Lấy và dịch kịch bản của một reel Instagram (lời nói + chữ hiện trên màn hình) sang tiếng Việt, kèm phân tích công thức viral. Dùng khi chị đưa link instagram.com/reel/... hoặc /p/... và muốn "dịch kịch bản", "lấy cap text trên video", "xem video này nói gì", hoặc Agent B cần phân tích reel của creator khác. Không dùng để sao chép nội dung — chỉ lấy công thức rồi viết lại theo giọng chị.
---

# Dịch kịch bản reel Instagram

## Trước khi làm
Đọc `/core/HO-SO-GOC.md` (quy định dự án). Việc dịch thuần thì không cần giọng chị; chỉ cần khi chuyển sang bước viết lại.

## Điều kiện môi trường (kiểm tra 1 lần)
- Token Apify đã lưu cho host `api.apify.com` (qua form bảo mật). Proxy tự gắn token — **không** đặt token vào file/lệnh, không hỏi chị dán vào chat. Nếu 401/403 → gọi `request_credential` cho host đó.
- Instagram.com bị chặn trực tiếp; mọi thứ đi qua Apify.
- Tải video cần host CDN của reel (`scontent-*.cdninstagram.com`) nằm trong danh sách cho phép. Tên host đổi theo từng lần chạy (đã gặp iad6-1, atl3-1, lga3-3...), nên thêm từng host rất bất tiện; công cụ của Claude không cho wildcard. **Khuyến nghị: chị tự đặt `*.cdninstagram.com` trong Settings → môi trường "Work" → Network** (wildcard chỉ chị đặt được). Nếu `[agent-proxy]` báo 403 cho host nào → thêm đúng host đó bằng `update_environment` (chị duyệt), rồi chạy lại.

## Quy trình
1. Chạy: `.claude/skills/dich-reel-instagram/scripts/fetch_reel.sh "<reel_url>" <thư_mục_tạm>` (dùng scratchpad, không ghi vào repo).
   Tạo ra `transcript.json`, `video.mp4`, `frames/sheet*.jpg` (mỗi ảnh 4 khung cách nhau 2 giây).
2. Đọc `transcript.json`: `transcript`, `segments`, `caption`, `language`, `onScreenText`, số liệu (likes, plays).
3. **Luôn Read các `frames/sheet*.jpg`** để lấy chữ trên màn hình. Actor chỉ đọc chữ khi video hoàn toàn không có lời; reel có nhạc nền hay bị nhận nhầm thành "có lời" (transcript chỉ là lời bài hát) → chữ thật nằm trên khung hình.
4. Phân biệt rõ trong kết quả: (a) lời nói, (b) chữ trên màn hình, (c) lời bài hát/nhạc. Nếu transcript lủng củng, nói rõ là có thể nghe sai trên nền nhạc — không đoán cho trơn.
5. Dịch sang tiếng Việt, trình bày bảng: Giây | Chữ gốc | Bản dịch.
6. Thêm mục ngắn "Công thức viral có thể học" (hook, nhịp, cấu trúc, chốt). Chỉ cấu trúc, không chép nguyên văn.
7. Hỏi chị có muốn viết lại theo giọng Khuyết / @dieuthu.diary không (chuyển Agent C; dùng skill `khuyet-caption` hoặc `post`).

## Lưu ý
- Chi phí: actor transcript tính phí theo reel; script đặt trần `MAXCOST` (mặc định $0.05). Lấy nhiều reel thì gom cùng một lần chạy, đừng chạy từng reel.
- Actor chặn chạy lại cùng một reel (trả kết quả cũ, không tính phí) — đừng thử lại nhiều lần để "lấy thêm" dữ liệu; hãy dùng khung hình.
- Link video hết hạn sau ~1 ngày.
- Không lưu video của người khác vào repo.
- Nếu không dùng được Apify: nhờ chị dán transcript hoặc đưa file video (rồi tách khung bằng ffmpeg).
