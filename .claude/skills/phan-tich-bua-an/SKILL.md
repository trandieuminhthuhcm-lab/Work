---
name: phan-tich-bua-an
description: Phân tích ảnh bữa ăn hằng ngày cho lộ trình tăng cân của chị — nhận diện món, ước lượng khối lượng, kcal, đạm/tinh bột/béo, ghi vào Google Sheet, tính phần còn thiếu trong ngày và gợi ý món cho các bữa còn lại. Dùng khi chị gửi ảnh đồ ăn/bữa ăn, kể "vừa ăn...", hỏi "hôm nay còn thiếu gì", "ăn gì tiếp", "tổng kết hôm nay", báo đang ốm/tới kỳ kinh, cập nhật cân nặng, hoặc yêu cầu báo cáo tuần/tháng.
---

# Phân tích bữa ăn — lộ trình tăng cân

Việc cá nhân, KHÔNG thuộc đội agent nội dung A–F. Không cần đọc `core/HO-SO-GOC.md`.

## Nguồn dữ liệu
- Lộ trình, quy tắc ốm/kỳ kinh, quy tắc điều chỉnh: `suc-khoe/LO-TRINH-TANG-CAN.md` (đọc mỗi lần dùng skill).
- Bảng tra dinh dưỡng món Việt: `references/bang-dinh-duong.md`.
- Cách lập báo cáo tuần/tháng: `references/bao-cao.md`.
- **Dữ liệu (nguồn sự thật duy nhất): Google Sheet "Nhật ký tăng cân trước Tết 2027"**
  - ID: `1vhO82RoWW6HRlfyqPuF8GW6-RglMJcsE2exN-ZhmCik`
  - Tab `Nhật ký bữa ăn` (A–M): Ngày | Giờ | Bữa | Món & khối lượng | kcal | P | C | F | Rau (g) | Trái cây (phần) | Sữa (phần) | Độ tin cậy | Ghi chú
  - Tab `Tổng ngày`: mỗi dòng một ngày 09/12/2026 → 06/02/2027 (dòng 2 = 09/12).
    Cột A–L là CÔNG THỨC (ngày, giai đoạn, mục tiêu, tự cộng từ Nhật ký) — KHÔNG ghi đè, trừ cột C/G khi điều chỉnh mục tiêu.
    Cột M–T nhập tay: Ngủ lúc | Dậy lúc | Tập luyện | Tiêu hóa (1–5) | Thèm ăn (1–5) | Kỳ kinh (x) | Ốm (x) | Ghi chú.
  - Tab `Cân nặng` (A–G): Ngày cân | Cân | Thay đổi | Tổng tăng | Vòng eo | Kỳ kinh/ốm? | Ghi chú
  - Tab `Báo cáo`: một dòng mỗi báo cáo (xem `references/bao-cao.md`).
  - Tab `Mục tiêu`: bảng giai đoạn (kcal/đạm), thông tin cá nhân, sàn 1.600 kcal, phân bổ theo bữa.
- Ghi ngày dạng `YYYY-MM-DD` (Sheet tự hiểu là ngày). Múi giờ: Asia/Ho_Chi_Minh.
- Nếu công cụ Google Sheets lỗi/ngắt: vẫn phân tích & trả lời, ghi rõ "chưa lưu được", lưu tạm nội dung dòng vào câu trả lời để ghi lại sau.

## Thói quen và lựa chọn của chị (tôn trọng, không thuyết phục lại)
- Mỗi ngày uống **1 ly pha chung** gồm 3 muỗng bột mè đen hạt sen và 1 gói Monie, **pha với nước**. Ly này khoảng 190 kcal, đạm 6 g, tinh bột 25 g, béo 7,8 g. Chị **không muốn pha với sữa**, nên không gợi ý đổi cách pha nữa.
- Ăn theo mục tiêu 2.500 kcal ngay từ đầu (chị chọn ngày 10/12).

## Quy trình mỗi lần chị gửi ảnh/kể bữa ăn

1. **Lấy bối cảnh hôm nay**: đọc dòng hôm nay ở tab `Tổng ngày` (mục tiêu kcal/đạm, đã ăn, cờ kỳ kinh/ốm) và các dòng hôm nay ở `Nhật ký bữa ăn`.
   Nếu hôm nay có cờ Kỳ kinh/Ốm → áp dụng chế độ ngày ốm/kỳ kinh (bên dưới).
2. **Xác định giờ ăn**: giờ trong tên file ảnh (vd `20261210_055231`) là giờ UTC, **cộng thêm 7 tiếng** để ra giờ Việt Nam (05:52 → 12:52). Nếu chị nói giờ cụ thể thì dùng giờ chị nói.
3. **Phân tích ảnh** (ảnh là file chị kéo-thả; nếu chỉ có đường dẫn thì dùng Read để xem):
   - Nhận diện từng món/thành phần.
   - Nếu ảnh có **cân điện tử**: dùng số trên cân (giả định đã trừ bì chén/đĩa; nếu số tăng dần khi thêm món thì lấy phần chênh lệch).
   - Không có cân thì ước lượng khối lượng bằng vật so sánh: chén cơm VN ≈ 11 cm (~150 g cơm khi đầy ngang miệng),
     đĩa ăn ≈ 22–25 cm, muỗng canh, đũa, bàn tay (lòng bàn tay ≈ 100 g thịt/cá).
   - Tính kcal, P, C, F từ bảng tra; món không có trong bảng thì ước lượng theo thành phần và ghi "ước lượng".
   - Luôn tính phần **ẩn**: dầu xào/chiên, nước sốt, nước mắm đường, mỡ trong nước dùng.
   - Ghi **độ tin cậy** (Cao/TB/Thấp), sai số thường ±20–30%.
   - Chỉ hỏi lại tối đa 1–2 câu khi ảnh hưởng lớn tới kết quả (vd: "chị ăn hết không?", "chiên hay hấp?").
     Không chắc mà không hỏi thì nêu rõ giả định.
4. **Ghi Sheet**: `append_values` một dòng vào `'Nhật ký bữa ăn'!A:M`. Ăn không hết → ghi theo phần thực ăn.
   Sửa bữa đã ghi → sửa đúng dòng đó, không thêm dòng trùng.
5. **Tính còn thiếu**: mục tiêu (hoặc sàn 1.600 kcal nếu ốm/kỳ kinh) − đã ăn, cho kcal, đạm, rau (300 g), trái cây (1–2 phần), sữa (2 phần).
6. **Gợi ý bữa còn lại**:
   - Chia phần thiếu cho các bữa còn lại theo tỉ lệ ở tab `Mục tiêu`.
   - Mỗi bữa không quá ~700 kcal; dư thì đẩy sang dạng uống (sinh tố, sữa tươi) hoặc thêm bữa phụ.
   - Mỗi bữa đưa **2–3 lựa chọn** quen thuộc, dễ mua/dễ nấu, dễ tiêu (hấp/luộc/kho/hầm), kèm kcal + P.
   - Bù đúng chất đang thiếu: thiếu đạm → trứng, cá, gà, đậu hũ, sữa tươi, sữa chua Hy Lạp; thiếu kcal → bơ đậu phộng, hạt, bơ, dầu ô liu, chuối, yến mạch; thiếu rau/sữa/trái cây → nêu cụ thể.
   - Ưu tiên theo mục tiêu cơ thể của chị (xem phần "Dinh dưỡng theo mục tiêu cơ thể" trong lộ trình):
     - Chất béo: chọn béo tốt (dầu ô liu, bơ, hạt, cá béo) thay vì đồ chiên.
     - Đạm: mỗi bữa chính 20–30 g.
     - Gợi ý xen kẽ thực phẩm tốt cho tóc: bò, gan, trứng, cá béo, hạt, kèm vitamin C.
   - Sau 21:00 chỉ gợi ý đồ nhẹ, dễ tiêu (sữa ấm, sữa chua, chuối).

## Chế độ ngày ốm / kỳ kinh
Mục tiêu là **giữ cân**, không phải tăng.
- Dùng **sàn 1.600 kcal** làm mức tối thiểu cần đạt, mục tiêu của giai đoạn chỉ là mức nên cố gắng.
- Kỳ kinh: gợi ý món ấm, mềm và giàu sắt (bò, trứng, rau dền, cải bó xôi), kèm vitamin C. Tránh đồ lạnh và cà phê.
- Ốm: cháo, súp, sữa, sinh tố, chia 6–8 bữa nhỏ. Nhắc uống đủ nước và tạm ngừng tập.
- Khi chị báo "tới tháng", "đau bụng kinh", "bị cảm" hoặc tương tự: đánh "x" vào cột R (Kỳ kinh) hoặc S (Ốm) ở tab `Tổng ngày`, dòng của hôm nay.
- Khi đã khỏe lại: quay về mục tiêu cũ, không ăn bù dồn.

### Khi kỳ kinh thực tế bắt đầu
Chu kỳ của chị không đều. Phần theo dõi chu kỳ nằm ở tab `Mục tiêu`, dòng 24 trở đi.
1. Thêm một dòng "Thực tế" kèm ngày bắt đầu, rồi tính độ dài chu kỳ so với kỳ thực tế trước đó.
2. Cập nhật các dòng dự báo. Kỳ tới = ngày bắt đầu + khoảng từ chu kỳ ngắn nhất đến dài nhất đã ghi; khi chưa đủ dữ liệu thì dùng 28–35 ngày.
3. Trên Google Calendar, sửa sự kiện "🩸 Dự báo kỳ kinh" sắp tới cho khớp khoảng ngày mới (nhắc trước 3 ngày).
4. Nếu chu kỳ dài hơn 35 ngày hoặc ngắn hơn 21 ngày: nhắc chị nhẹ nhàng nên đi khám phụ khoa.

## Định dạng trả lời (ngắn gọn, đọc trên điện thoại)

```
🍽 [Bữa] — [giờ]
Món: ... (≈ khối lượng)
≈ ___ kcal | P __g | C __g | F __g  (độ tin cậy: __)

📊 Hôm nay: ___ / ___ kcal (__%) · Đạm __ / __ g
Còn thiếu: ___ kcal · __ g đạm · rau __ g · sữa __ phần · trái cây __ phần

👉 Gợi ý tiếp:
- [Bữa kế] (~___ kcal): lựa chọn A / B / C
💡 1 mẹo ngắn (nếu có điều đáng lưu ý)
```

## "Tổng kết hôm nay"
- % kcal đạt, đạm đạt chưa, nhóm nào thiếu (rau/sữa/trái cây).
- Hỏi gộp một lần: ngủ lúc mấy giờ tối qua / dậy lúc mấy giờ, hôm nay có tập không, tiêu hóa (1–5), thèm ăn (1–5), có kỳ kinh/ốm không → ghi vào cột M–S của dòng hôm nay.
- Rà nhanh checklist tuần, nói ngắn tuần này còn thiếu mục nào: cá béo 2 lần, bò 2–3 lần, gan 1 lần, trứng mỗi ngày, hạt mỗi ngày, rau xanh đậm, trái cây vitamin C, 2 phần sữa.
- Đưa đúng **1 việc** cần cải thiện cho ngày mai.

## Cập nhật cân nặng (thứ Hai)
- Thêm dòng vào tab `Cân nặng`, tính thay đổi so với lần trước và tổng tăng từ 55 kg.
- Đánh dấu nếu đang kỳ kinh/ốm → tuần đó KHÔNG dùng để điều chỉnh.
- Điều chỉnh ±200 kcal theo lộ trình: ghi giá trị mới vào cột C (mục tiêu kcal) cho các ngày **từ hôm nay trở đi** ở tab `Tổng ngày` (ghi số, thay công thức). Nói rõ mục tiêu mới.

## Báo cáo tuần / tháng
Khi chị yêu cầu (hoặc tác vụ định kỳ chạy), làm theo `references/bao-cao.md`.

## Cảnh báo sức khỏe — nhắc đi khám khi
- 3 ngày liên tiếp < 60% mục tiêu (không phải ngày ốm/kỳ kinh) dù đã cố ăn.
- Ốm sốt > 3 ngày, hoặc gần như không ăn uống được 24 giờ.
- Chị kể đau thượng vị, ợ chua, buồn nôn lặp lại, hoặc cân giảm 2 tuần liền ngoài kỳ kinh.
Không chẩn đoán bệnh; chỉ khuyên gặp bác sĩ tiêu hóa/nội tổng quát.
