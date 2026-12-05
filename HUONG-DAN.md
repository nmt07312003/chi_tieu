# Thu Chi

Quản lý chi tiêu theo tuần: chi tiêu cá nhân và chi tiêu gia đình (7 cột Thứ 2 → Chủ nhật, kéo thả hoạt động rồi điền số tiền),
khoản chi lớn theo tháng, tiết kiệm theo tháng + mục tiêu lớn, thu nhập theo khoản, quỹ tuần, chi tháng và thống kê.
Có nền sáng / tối (nút 🌙 / ☀️ cuối cột menu) và mẹo tiết kiệm ở góc trên (bấm để đổi mẹo).

## Bật / tắt
**Cách dễ nhất (Windows):** bấm đúp **`start.cmd`** → app chạy bằng Docker (tự mở Docker Desktop nếu đang tắt) → trình duyệt tự mở.
Bấm đúp **`stop.cmd`** để tắt app. Máy chưa cài Docker thì `start.cmd` tự dùng bản Node.js gọn nhẹ (~40 MB, tải vào thư mục `.node`);
khi đó đóng cửa sổ đen = tắt app.

**Gõ lệnh Docker:** mở Docker Desktop, rồi mở PowerShell trong thư mục app và chạy:

```powershell
docker compose up -d      # bật app
docker compose down       # tắt app
```

**Dùng Node.js có sẵn:** `node server.js` (Node.js 20 trở lên).

Mở app: **http://localhost:5050**. Đừng mở file `public\index.html` trực tiếp, vì mở kiểu đó app không lưu được dữ liệu.
Chỉ chạy **một** bản app tại một thời điểm, vì các bản cùng dùng cổng 5050 (đổi cổng: đặt biến `PORT` trước khi bật).

## Cột chức năng (bên trái)
| Mục | Địa chỉ | Dùng để |
|---|---|---|
| 👤 Chi tiêu cá nhân | `/#ca-nhan` | Quỹ tuần cá nhân + 7 cột ngày; khu Khoản chi ở dưới để kéo lên |
| 🏠 Chi tiêu gia đình | `/#gia-dinh` | Giống trên nhưng dữ liệu, hoạt động và quỹ tuần riêng cho gia đình |
| 💎 Khoản chi lớn | `/#chi-lon` | Quỹ đá bóng, spa, du lịch, đưa mẹ tiền nhà, đi học, thuốc, skincare, quần áo giày dép, đi chơi, khác |
| 🐷 Mục tiêu tiết kiệm | `/#tiet-kiem` | Mục tiêu tiết kiệm từng tháng (đạt thì có ✓), dải 12 tháng, mục tiêu lớn dự kiến theo tháng |
| 💰 Thu nhập | `/#thu` | Khoản thu của tháng; đã chi (tách cá nhân / gia đình / chi lớn); để dành tiết kiệm; còn lại |
| 🗓️ Chi tháng | `/#thang` | Mỗi tuần một cột dọc, liệt kê từng khoản tốn bao nhiêu (chọn Cá nhân / Gia đình / Chi lớn) |
| 📊 Thống kê | `/#thong-ke` | Biểu đồ cột theo tuần (từng ngày) hoặc theo tháng (từng tuần); xem 1 kỳ hoặc so sánh 3 kỳ; số liệu nhanh, bảng số, và chi tiết từng khoản so với kỳ trước |

## Cách dùng
- **Ghi chi (cá nhân / gia đình):** kéo một hoạt động ở khu **Khoản chi** (dưới bảng tuần) lên một ngày → gõ số tiền → Enter.
  - Chưa biết số tiền thì bấm **Hủy**. Khoản đó hiện chữ **"nhập tiền"** màu cam, bấm vào để điền sau.
  - Không kéo được? Bấm chọn hoạt động (viền tím), rồi bấm vào ngày. Bấm Esc để bỏ chọn.
  - Khoản không có trong danh sách: bấm nút **+** ở đầu cột ngày.
- **Xóa:** rê chuột vào khoản chi, hoạt động hoặc khoản chi lớn → bấm nút **×** đỏ ở góc. Hoặc bấm vào khoản đó → **Xóa**.
- **Sửa khoản chi:** bấm vào khoản đó. **Chuyển sang ngày khác:** kéo khoản đó sang cột khác.
- **Tạo / sửa hoạt động:** nút **+ Tạo** hoặc ✎ (cá nhân và gia đình có danh sách riêng).
- **Quỹ tuần:** **Lập quỹ tuần** ở đầu bảng → số tiền được tiêu trong tuần đó (cá nhân và gia đình có quỹ riêng).
  - Chỉ tính **tuần đang xem**: đã chi, còn được tiêu, trung bình mỗi ngày còn lại.
  - Thanh chuyển cam khi dùng từ 80% quỹ, đỏ khi vượt quỹ. **Dùng lại …** để lấy quỹ của tuần trước.
- **Khoản chi lớn:** bấm vào một mục (vd 💆 Đi spa) → số tiền, ngày, ghi chú (vd "Đà Lạt 3 ngày") → Lưu.
- **Tiết kiệm tháng:** trang Mục tiêu tiết kiệm → **Đặt mục tiêu tháng** (vd `500k`) → mỗi lần cất tiền bấm **+ Để dành**.
  - Đủ số tiền thì hiện dấu **✓** lớn; dải **12 tháng** cho thấy tháng nào đạt ✓, tháng nào thiếu ✗.
  - **Dùng lại …** để lấy mục tiêu của tháng trước. Đổi tháng bằng ◀ ▶.
- **Mục tiêu lớn:** **+ Mục tiêu lớn** → chọn loại (Đi du lịch, Mua xe, Laptop / điện thoại, Quỹ dự phòng, Học phí, Khác),
  số tiền cần, **tháng dự kiến** (không bắt buộc). Thẻ hiện đã góp / cần, còn thiếu, mỗi tháng cần để dành bao nhiêu; đủ tiền thì **✓ Đã đạt**.
  - Khi **+ Để dành**, chọn "Tiết kiệm chung" hoặc một mục tiêu lớn; cả hai đều tính vào tiết kiệm của tháng đó.
  - Tiền để dành trong tháng được trừ vào "Còn lại" ở trang Thu nhập. Xóa mục tiêu lớn sẽ xóa luôn các lần góp vào nó.
- **Góc tiết kiệm** (bên phải trang Thu nhập và Mục tiêu tiết kiệm): heo đất + 500 câu danh ngôn, tục ngữ, meme, mẹo về tiền.
  Tự đổi câu mỗi 60 giây (thanh hồng dưới cùng đếm giờ); bấm vào câu hoặc ▶ để đổi, ◀ để xem lại câu trước.
  Thêm / sửa câu trong `public\quotes.js`.
- **Thống kê:** chọn loại chi (Cá nhân / Gia đình / Chi lớn / Tất cả) → **Theo tuần** hoặc **Theo tháng** → **1 kỳ** hoặc **So sánh 3 kỳ**.
  Rê chuột vào cột để xem số tiền; "Xem số liệu dạng bảng" để đọc chính xác.
- **Nền sáng / tối:** bấm 🌙 / ☀️ ở cuối cột menu. App nhớ lựa chọn; lần đầu theo cài đặt của máy.
- **Thu nhập:** **+ Thêm khoản thu** (theo tháng đang xem). Bấm vào khoản thu để sửa hoặc xóa.
- Gõ tiền tắt được: `30k` = 30.000 ₫, `1.5tr` = 1.500.000 ₫, `200.000` hoặc `200000`.

## API
Mỗi loại một API và một file dữ liệu riêng:

| API | Dữ liệu | File |
|---|---|---|
| `/api/thu` | Khoản thu `{ id, month: "YYYY-MM", name, amount }` | `data\thu.json` |
| `/api/chi` | Chi tiêu cá nhân `{ id, date: "YYYY-MM-DD", name, amount, icon, activityId }` (amount = 0: chưa điền) | `data\chi.json` |
| `/api/chi-gia-dinh` | Chi tiêu gia đình (cùng dạng với chi cá nhân) | `data\chi-gia-dinh.json` |
| `/api/chi-lon` | Khoản chi lớn `{ id, date, category, name, amount }` | `data\chi-lon.json` |
| `/api/hoat-dong` | Hoạt động để kéo thả `{ id, name, icon, scope: "ca-nhan" \| "gia-dinh" }` | `data\hoat-dong.json` |
| `/api/quy-tuan` | Quỹ tuần `{ id, week: "YYYY-MM-DD" (Thứ 2), amount, scope }`, mỗi tuần một quỹ cho mỗi loại | `data\quy-tuan.json` |
| `/api/muc-tieu-thang` | Mục tiêu tiết kiệm tháng `{ id, month: "YYYY-MM", amount }`, mỗi tháng một mục tiêu | `data\muc-tieu-thang.json` |
| `/api/muc-tieu` | Mục tiêu lớn `{ id, name, icon, target, expectedMonth: "YYYY-MM" \| null }` | `data\muc-tieu.json` |
| `/api/gop-tiet-kiem` | Lần để dành `{ id, goalId (null = tiết kiệm chung), date, amount, note }` (xóa mục tiêu → xóa luôn các lần góp) | `data\gop-tiet-kiem.json` |

`category` của khoản chi lớn: `da-bong`, `spa`, `du-lich`, `tien-nha`, `hoc`, `thuoc`, `skincare`, `quan-ao`, `di-choi`, `khac`.

Mỗi API đều có:

| Lệnh | Việc |
|---|---|
| `GET /api/<loai>` | Danh sách. Lọc: `?month=2026-12` (thu), `?from=2026-12-01&to=2026-12-31` (chi, chi-gia-dinh, chi-lon), `?scope=gia-dinh` (hoat-dong, quy-tuan), `?week=2026-12-14` (quy-tuan), `?goalId=…` (gop-tiet-kiem), `?month=2026-12` (muc-tieu-thang) |
| `GET /api/<loai>/<id>` | Một khoản |
| `POST /api/<loai>` | Thêm (gửi JSON, không cần id) → trả về khoản vừa tạo |
| `PUT /api/<loai>/<id>` | Sửa (chỉ gửi trường cần đổi) → trả về khoản sau khi sửa |
| `DELETE /api/<loai>/<id>` | Xóa |

Ví dụ thêm khoản chi lớn từ PowerShell:

```powershell
Invoke-RestMethod http://localhost:5050/api/chi-lon -Method Post -ContentType 'application/json; charset=utf-8' -Body ([Text.Encoding]::UTF8.GetBytes('{"date":"2026-12-15","category":"spa","name":"Đi spa","amount":300000}'))
```

## Dữ liệu
- Sao lưu các file `data\*.json` (trừ `*.backup.json`) là đủ.
- Mỗi lần ghi, bản trước được giữ ở `*.backup.json`.

## Sửa / custom
| Muốn sửa | File | Sau khi sửa |
|---|---|---|
| Giao diện, bảng, màu sắc (sáng: `:root`, tối: `[data-theme="dark"]`), nhóm khoản chi lớn (`BIG_CATS`), loại mục tiêu (`GOAL_PRESETS`), mẹo (`TIPS`), hình chìm (`makeWatermark`) | `public\index.html` | Tải lại trang |
| API, cách lưu dữ liệu, hoạt động tạo sẵn | `server.js` | `docker compose restart` |

> ⚠️ App không có mật khẩu, chỉ mở trên máy này (`127.0.0.1:5050`). Đừng sửa cổng thành `5050:5050` hay mở ra mạng.
