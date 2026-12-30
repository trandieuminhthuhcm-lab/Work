# Quy tắc ghi sổ chi tiêu

Sổ chính: Google Sheets "Chi tiêu năm 2026", mỗi tháng một tab ("Tháng 10", "Tháng 11"...).
Link: https://docs.google.com/spreadsheets/d/1hEWfbRhrWTYZFSEvDlFr-NmbvxGqn-OYrbZsOz560Rk/edit

## Cách ghi trong sổ
- Số tiền ghi theo đơn vị nghìn đồng (70 = 70.000đ).
- Cột D: hình thức trả (tm, ck, momo, shopee, thẻ). Cột E: ngày dạng chữ "dd/mm". Cột F: món. Cột L: ghi chú.
- Tiền trả bằng tiền mặt, chuyển khoản, ví, thẻ VCB ghi ở cột H. Cà **thẻ khác** (không trừ vào tài khoản VCB, ví dụ Kingfood) ghi ở cột I.
- Ba mục: Nhu cầu (ăn uống ngoài, cà phê, ship, Grab), Đi chợ (thực phẩm, đồ dùng bếp, siêu thị), Tạp hóa (mua sắm, dịch vụ, vải, Netflix, Claude...).
- Tiền vào ghi ở bảng "Nguồn" (cột O–R).
- Dòng 139 ("Tổng"), đã sửa từ Tháng 9 trở đi:
  - I139 (tổng thẻ khác) `=SUM(I2:I41,I43:I98,I100:I138)`
  - K139 (tổng chi thực tế) `=SUM(M1,M42,M99)+I139`
  - M139 (tiền vào) `=sum(Q56:Q138)`, N139 (còn lại) `=M139-K139`
  - C139 (% chi so với thu) `=IF(M139=0,0,K139/M139)`
  Tạo tab tháng mới bằng cách nhân bản tab tháng trước rồi xóa dữ liệu cũ, để giữ công thức này.

## Khoản định kỳ cần nhắc (kiểm tra mỗi khi ghi sổ)
- **Netflix**: trả qua MoMo, 231k ngày 18/9 và 18/10, tăng lên **273k ngày 14/11**. Kỳ tiếp theo khoảng 14/12.
- **Google**: MoMo **165.556đ** vào cuối tháng (30/9, 31/10, 30/11). Chị đã **hủy ngày 10/12/2026**, không còn kỳ thu nữa. Chưa rõ là gói nào.
- **Claude**: thẻ VCB Visa, 22,22 USD, ngày 3 hằng tháng (khoảng 590–600k).
- **YouTube Premium**: có thư chào mừng ngày 1/8/2026, nhưng chưa thấy dòng thu nào ghi tên YouTube trong sổ hay sao kê.

## Cách tính từ 26/11/2026 (chị quy định)
- Các khoản **chưa rõ là gì trước 26/11** không tính vào chi tiêu, cất ở tab **"Chưa rõ (không tính)"** để xem lại. Từ 26/11 trở đi phải rõ từng khoản.
- **Chuyển khoản**: đối chiếu số tiền với **bill / sao kê**; chị nói số gần đúng (ví dụ "570 mấy") thì lấy số trên bill.
- **Hoàn tiền** (Shopee) vào **ví ShopeePay**, không về ngân hàng.
- Chị báo **hôm nào là trả hôm đó**.
- Đơn Shopee **không thấy trừ** trong sao kê VCB = trả bằng **ShopeePay** (ghi cột D là "shopeepay").

## Chi phí kinh doanh (tách riêng)
- Chi phí làm hàng cho Khuyết (**vải, lụa, dây kéo, tiền may áo**…) và chi phí **công việc UGC** (ví dụ iPad 3.550k ngày 29/11) ghi ở tab **"Chi phí kinh doanh"**, không ghi ở mục Tạp hóa của tháng. Tab này có cột Tháng (số 11, 12…) và tự cộng theo tháng.
- Chưa tách: ship hàng, Claude/AI/Google, đồ bơi, nến thơm — chờ chị xác nhận.
- **Tiền cọc được hoàn lại** (ví dụ xưởng cắt may trả cọc 29/11) **không tính là tiền vào**.

## Người nhận hay gặp trong sao kê (chỉ ghi tên, không ghi số tài khoản)
- **Quán Kem Neo** (MB) = kem muối, cacao. **Anni Coffee** (ZaloPay) = cacao.
- **Trần Văn Nuôi** (qua MoMo) = sửa xe. **Dương Anh Tuấn** = vịt quay. **Nguyễn Thị Cẩm Tiên** (TPBank) = vịt lộn.
- **Nguyễn Thị Tân Huệ** (Sacombank) = nước dừa, trái dừa. **Hoa Sứ Đỏ** (MB) = rau. **Nguyễn Thị Liên** (Agribank) = tôm, mực.
- **Công ty CP Sữa Việt Nam** = sữa cao đạm. **Công ty TNHH Waysstation** = phòng tập.
- **Lê Thị Kim Nguyên** (ACB) = vải làm hàng Khuyết. **Tiệm Nail Alice** = làm móng. **King Food** = Kingfood.
- Sao kê 16/11–25/11 đã đối chiếu đầy đủ (số dư khớp từng giao dịch).

## Chi cho cả nhà (4 người)
- Chị mua **đồ ăn (đi chợ, Kingfood), nước xả, lau sàn** cho cả nhà **4 người**. Khi chị hỏi "chi cho mình tôi", tính **phần của chị = 1/4** các khoản này, không tính cả khoản.
- Mục Đi chợ + cà thẻ Kingfood coi là chi chung. Chị cũng xác nhận **chung cả nhà**: túi bóng, tăm chỉ, vịt quay, vịt lộn (cùng ăn thì chia 1/4).
- **Riêng của chị (100%)**: đồ cho mèo (hạt mèo, khung leo trèo…) và **mừng cưới** (ví dụ 600k tiền mặt 14/11 đã tính trong Tạp hóa tháng 11).
- Đồ ăn ngoài, cà phê, ship, Grab coi là chi riêng của chị, trừ khi chị nói khác.
- Chi phí kinh doanh (tab "Chi phí kinh doanh") luôn tách riêng, không tính vào chi cá nhân.

## Quy tắc nhận diện giao dịch
- **Điện thoại** (mục Nhu cầu): 199k qua thẻ VCB ngày 26/11 (2 lần) là đóng tiền điện thoại.
- Chuyển khoản cho **Nguyễn Thị Thu Hiền** (nội dung "MBTSW…"): chị đoán là **mua rau**, ghi mục Đi chợ.
- Nạp ví (MoMo/ShopeePay) **17.000đ hoặc 26.000đ** = **phí ship Grab** mặc định.
- Chuyển khoản cho **Nguyễn Mạnh Tuấn (QR 90073, VietinBank)** = **đi cà phê** (mục Nhu cầu).
- Chuyển khoản cho **Cao Thị Mỹ Linh (nội dung QR "KOVQR…")** = **sữa chua** (mục Đi chợ).
- MoMo trả **Google 165.556đ** (cuối tháng, ví dụ 31/10 và 30/11) = **đăng ký hàng tháng**, mục Tạp hóa.
- Chuyến **Be / Xanh SM** đi hoặc về **Trung Tâm Tiếng Anh** = đi học, mục Nhu cầu.
- Đơn Shopee/TikTok không có ngày đặt trong ảnh: ước tính ngày đặt = **hạn đánh giá trừ khoảng 33–36 ngày**, ghi dấu "~" ở cột ngày. Khi có sao kê thì lấy **ngày và số tiền trên sao kê** (bỏ dấu "~").
- Sao kê VCB: dòng **"Ecom…VED…CashIn"** = quẹt thẻ ghi nợ VCB khi mua online (Shopee, ShopeeFood, Be, Xanh SM…), ghi cột D là "thẻ VCB" hoặc tên sàn, tiền ở cột H. Dòng **"Ecom…MOMO…CashIn"** = nạp MoMo. **Thẻ VCB Visa tại MOCAVN** = Grab. **ANTHROPIC CLAUDE SUB** = Claude hàng tháng (22,22 USD).
- Một lần trừ thẻ có thể gộp nhiều đơn Shopee (cộng các đơn ra đúng số tiền trừ).
- Đơn Shopee ghi "Đã hoàn tiền" thì không tính.
- Đơn siêu thị: số tiền **trùng** với một giao dịch trong sao kê/ví = chuyển khoản (hoặc MoMo); **không trùng** = cà thẻ khác.
- Cùng một món nhưng **khác ngày** là mua nhiều lần, không phải mua trùng.
- Đơn TikTok/Shopee đã hủy hoặc trả hàng thì **không tính**. Tiền hoàn TikTok có thể vào **ví TikTok**.
- Nạp ví rồi được hoàn/thất bại (ví dụ Grab thất bại) thì chỉ tính lần trả thành công.
- Thông báo ngân hàng trùng: kiểm tra số dư, nếu số dư chỉ giảm một lần thì chỉ ghi một lần.
