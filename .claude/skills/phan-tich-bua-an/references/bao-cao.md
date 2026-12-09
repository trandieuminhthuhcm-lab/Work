# Cách lập báo cáo tuần / tháng

Nguồn: Google Sheet `1vhO82RoWW6HRlfyqPuF8GW6-RglMJcsE2exN-ZhmCik` (tab `Tổng ngày`, `Cân nặng`, `Báo cáo`, `Mục tiêu`).

## Kỳ báo cáo
- **Tuần**: thứ Hai → Chủ nhật vừa qua. Cân đầu kỳ = lần cân gần nhất trước/bằng thứ Hai đầu kỳ; cân cuối kỳ = lần cân sáng thứ Hai ngày lập báo cáo (nếu chưa có thì lấy lần gần nhất và ghi chú "chưa cân").
- **Tháng**: ngày 1 → ngày cuối tháng vừa qua (tháng 12/2026 tính từ 09/12).
- **Tổng kết cuối lộ trình**: 09/12/2026 → 06/02/2027.

## Chỉ số (một dòng ở tab `Báo cáo`, cột A–Q)
| Cột | Chỉ số | Cách tính |
|---|---|---|
| A | Loại | Tuần / Tháng / Tổng kết |
| B | Kỳ | vd "Tuần 2", "Tháng 12/2026" |
| C–D | Từ / Đến | ngày `YYYY-MM-DD` |
| E | Số ngày có ghi nhật ký | ngày có kcal đã ăn > 0 |
| F | kcal TB/ngày | trung bình trên các ngày có ghi |
| G | % mục tiêu TB | trung bình cột E (% mục tiêu) trên các ngày có ghi |
| H | Số ngày đạt ≥ 90% kcal | |
| I | Đạm TB (g) | |
| J | Số ngày đủ đạm | đạm ≥ mục tiêu đạm |
| K–M | Cân đầu / cuối / thay đổi | từ tab `Cân nặng` |
| N | Buổi tập | số ngày có ghi tập / số buổi kế hoạch (thứ 2-4-6 từ 23/12; trước đó kế hoạch = 0) |
| O | Giờ ngủ TB | trung bình cột "Ngủ lúc" (giờ sau nửa đêm tính +24h khi lấy TB) |
| P | Ngày kỳ kinh / ốm | vd "4 / 1" |
| Q | Nhận xét & việc cần làm kỳ tới | 3–5 câu: điểm tốt, điểm cần cải thiện, mục tiêu kcal kỳ tới (có điều chỉnh không), 1–2 việc cụ thể |

## Đánh giá
- So cân thực tế với cân kỳ vọng giai đoạn (tab `Mục tiêu`): đúng tiến độ / chậm / nhanh.
- Tách riêng ngày kỳ kinh/ốm khi đánh giá: nêu % mục tiêu TB **của các ngày bình thường** và xem ngày ốm/kỳ kinh có đạt sàn 1.600 kcal không.
- Quy tắc điều chỉnh (từ tuần 3): tăng < 0,3 kg/tuần → +200 kcal; > 1 kg/tuần → −200 kcal; tuần có kỳ kinh/ốm → không điều chỉnh. Nếu điều chỉnh, ghi số mới vào cột C (mục tiêu kcal) tab `Tổng ngày` cho các ngày từ hôm nay trở đi.
- Thiếu dữ liệu (ít hơn 4 ngày có ghi trong tuần): nói rõ, nhắc nhẹ việc chụp ảnh, không kết luận vội.
- Cảnh báo sức khỏe theo SKILL.md nếu có.

## Đầu ra
1. Thêm dòng vào tab `Báo cáo`.
2. Tin nhắn tóm tắt ngắn (đọc trên điện thoại), dạng:
```
📅 Báo cáo [tuần/tháng] [kỳ] (dd/mm–dd/mm)
⚖️ Cân: __ → __ kg (__ kg) · tiến độ: đúng/chậm/nhanh
🍽 Ăn: TB __ kcal/ngày (__% mục tiêu) · __/__ ngày đạt · đạm TB __ g
💪 Tập: __/__ buổi · 😴 Ngủ TB: __:__
🩸 Kỳ kinh/ốm: __ ngày
✅ Tốt: ...
🎯 Kỳ tới: mục tiêu __ kcal · việc 1 · việc 2
```
