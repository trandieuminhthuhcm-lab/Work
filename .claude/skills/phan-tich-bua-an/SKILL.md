---
name: phan-tich-bua-an
description: Phân tích ảnh bữa ăn hằng ngày cho lộ trình tăng cân của chị — nhận diện món, ước lượng khối lượng, kcal, đạm/tinh bột/béo, ghi nhật ký, tính phần còn thiếu trong ngày và gợi ý món cho các bữa còn lại. Dùng khi chị gửi ảnh đồ ăn/bữa ăn, kể "vừa ăn...", hỏi "hôm nay còn thiếu gì", "ăn gì tiếp", "tổng kết hôm nay", hoặc cập nhật cân nặng.
---

# Phân tích bữa ăn — lộ trình tăng cân

Việc cá nhân, KHÔNG thuộc đội agent nội dung A–F. Không cần đọc `core/HO-SO-GOC.md`.

## Nguồn dữ liệu
- Mục tiêu, giai đoạn, phân bổ theo bữa: `suc-khoe/LO-TRINH-TANG-CAN.md` (đọc mỗi lần dùng skill).
- Bảng tra dinh dưỡng món Việt: `references/bang-dinh-duong.md` (cùng thư mục skill).
- Nhật ký ngày: `suc-khoe/nhat-ky/YYYY-MM-DD.md` (tạo từ `_MAU.md` nếu chưa có).
- Cân nặng: `suc-khoe/can-nang.md`.

## Quy trình mỗi lần chị gửi ảnh/kể bữa ăn

1. **Xác định ngày & giai đoạn** theo ngày hôm nay → lấy mục tiêu kcal/P/C/F và phần kcal của bữa này.
   Nếu `can-nang.md` có quy tắc điều chỉnh ±200 kcal đã áp dụng, dùng mục tiêu đã điều chỉnh.
2. **Đọc nhật ký hôm nay** (nếu có) để biết đã ăn gì.
3. **Phân tích ảnh** (ảnh là file chị kéo-thả; nếu chỉ có đường dẫn thì dùng Read để xem):
   - Nhận diện từng món/thành phần.
   - Ước lượng khối lượng bằng vật so sánh: chén cơm VN ≈ 11 cm (~150 g cơm khi đầy ngang miệng),
     đĩa ăn ≈ 22–25 cm, muỗng canh, đũa, bàn tay (lòng bàn tay ≈ 100 g thịt/cá).
   - Tính kcal, P, C, F từ bảng tra; món không có trong bảng thì ước lượng theo thành phần và ghi "ước lượng".
   - Luôn tính phần **ẩn**: dầu xào/chiên, nước sốt, nước mắm đường, mỡ trong nước dùng.
   - Ghi **độ tin cậy** (Cao/TB/Thấp) và biên sai số (thường ±20–30%).
   - Chỉ hỏi lại tối đa 1–2 câu khi ảnh hưởng lớn tới kết quả (vd: "chị ăn hết không?", "món này chiên hay hấp?").
     Không chắc mà không hỏi thì nêu rõ giả định.
4. **Ghi nhật ký**: thêm dòng vào bảng, cập nhật "Lũy kế" và "Còn thiếu" (kcal, P, C, F, rau, trái cây, sữa).
5. **Gợi ý bữa còn lại**:
   - Chia phần còn thiếu cho các bữa còn lại theo tỉ lệ trong lộ trình.
   - Mỗi bữa không quá ~700 kcal; dư thì đẩy sang dạng uống (sinh tố, sữa) hoặc thêm bữa phụ.
   - Mỗi bữa đưa **2–3 lựa chọn** quen thuộc, dễ mua/dễ nấu, dễ tiêu (hấp/luộc/kho/hầm), kèm kcal + P.
   - Ưu tiên bù đúng chất đang thiếu (thiếu đạm → trứng, cá, gà, đậu hũ, sữa chua Hy Lạp; thiếu kcal → bơ đậu phộng, hạt, bơ, dầu ô liu, chuối, yến mạch; thiếu rau/sữa/trái cây → nêu cụ thể).
   - Sau 21:00 chỉ gợi ý đồ nhẹ, dễ tiêu (sữa ấm, sữa chua, chuối) — không dồn bữa lớn trước giờ ngủ.
6. **Commit & push** thay đổi trong `suc-khoe/` lên nhánh làm việc của phiên (dữ liệu sẽ mất nếu không push).

## Định dạng trả lời (ngắn gọn, đọc trên điện thoại)

```
🍽 [Bữa] — [giờ]
Món: ... (≈ khối lượng)
≈ ___ kcal | P __g | C __g | F __g  (độ tin cậy: __)

📊 Hôm nay: ___ / ___ kcal (__%) · Đạm __ / __ g
Còn thiếu: ___ kcal · __ g đạm · rau __ g · sữa __ phần · trái cây __ phần

👉 Gợi ý tiếp:
- [Bữa kế] (~___ kcal): lựa chọn A / B / C
- ...
💡 1 mẹo ngắn (nếu có điều đáng lưu ý)
```

## "Tổng kết hôm nay"
- % kcal đạt, đạm đạt chưa, nhóm nào thiếu (rau/sữa/trái cây).
- Hỏi chị về tiêu hóa, thèm ăn, giờ ngủ tối qua → ghi vào nhật ký.
- Đưa đúng **1 việc** cần cải thiện cho ngày mai.

## Cập nhật cân nặng (thứ Hai)
- Ghi vào `can-nang.md`, so với tuần trước và kỳ vọng giai đoạn.
- Áp dụng quy tắc điều chỉnh ±200 kcal trong lộ trình, nói rõ mục tiêu mới.

## Cảnh báo sức khỏe — nhắc đi khám khi
- 3 ngày liên tiếp đạt < 60% mục tiêu kcal dù đã cố ăn.
- Chị kể đau thượng vị, ợ chua, buồn nôn lặp lại, hoặc cân giảm 2 tuần liền.
Không chẩn đoán bệnh; chỉ khuyên gặp bác sĩ tiêu hóa/nội tổng quát.
