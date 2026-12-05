# 🐷 Thu Chi

App quản lý thu chi cá nhân đơn giản cho sinh viên, chạy ngay trên máy tính của bạn:

- **Chi tiêu cá nhân / gia đình** theo tuần: 7 cột Thứ 2 → Chủ nhật, kéo thả hoạt động vào ngày rồi điền số tiền, có **quỹ tuần**.
- **Khoản chi lớn**: quỹ đá bóng, spa, du lịch, đưa mẹ tiền nhà, đi học, thuốc, skincare, quần áo, đi chơi…
- **Tiết kiệm**: mục tiêu theo tháng (đạt thì có ✓), mục tiêu lớn dự kiến theo tháng, góp tiền dần.
- **Thu nhập**, **Chi tháng**, **Thống kê** dạng biểu đồ cột (theo tuần / tháng, so sánh 3 kỳ).
- **Góc tiết kiệm**: heo đất + 500 câu danh ngôn, tục ngữ, meme, mẹo — tự đổi mỗi phút.
- Nền sáng / tối, giao diện tiếng Việt, tiền VNĐ (gõ tắt `30k`, `1.5tr`).

## 🚀 Cách dùng (không cần biết code) — Windows

**Cần cài trước:** [Docker Desktop](https://www.docker.com/products/docker-desktop/) (cài một lần, miễn phí).

1. Trên trang này bấm nút xanh **Code** → **Download ZIP**.
2. Mở file ZIP vừa tải → **Extract All / Giải nén tất cả** ra một thư mục (vd: Desktop).
3. Vào thư mục vừa giải nén, **bấm đúp `start.cmd`**.
   - Nếu Windows hiện cảnh báo "Windows protected your PC": bấm **More info / Thông tin thêm** → **Run anyway / Vẫn chạy**.
   - Docker Desktop đang tắt thì `start.cmd` **tự mở Docker Desktop** và chờ nó sẵn sàng.
   - **Lần đầu** Docker tải bản Node.js (~50 MB) nên chờ chút; lần sau mở rất nhanh.
4. Trình duyệt tự mở trang **http://localhost:5050** — dùng thôi! 🎉

| Muốn | Làm |
|---|---|
| Bật app / mở lại trang | Bấm đúp **`start.cmd`** (app đang chạy thì nó chỉ mở lại trình duyệt) |
| Tắt app | Bấm đúp **`stop.cmd`** (app chạy nền trong Docker, đóng cửa sổ đen thì app vẫn chạy) |
| Sao lưu dữ liệu | Chép thư mục **`data`** cạnh `start.cmd` |
| Lên bản mới | Tải ZIP mới, giải nén, **chép thư mục `data` cũ** sang thư mục mới |

> Máy **chưa cài Docker**? `start.cmd` vẫn chạy được: nó tự tải bản Node.js gọn nhẹ (~40 MB, từ nodejs.org,
> có kiểm tra SHA-256) vào thư mục `.node`. Khi đó **đóng cửa sổ đen = tắt app**.

## Cách khác (cho người biết dùng lệnh)

```bash
git clone https://github.com/nmt07312003/chi_tieu.git
cd chi_tieu
docker compose up -d        # bật; tắt: docker compose down
# hoặc không dùng Docker:
node server.js              # cần Node.js 20 trở lên
```

Rồi mở **http://localhost:5050**.

## Hướng dẫn chi tiết & API

Xem [HUONG-DAN.md](HUONG-DAN.md): cách dùng từng trang và danh sách API
(`/api/thu`, `/api/chi`, `/api/chi-gia-dinh`, `/api/chi-lon`, `/api/hoat-dong`, `/api/quy-tuan`,
`/api/muc-tieu-thang`, `/api/muc-tieu`, `/api/gop-tiet-kiem`).

> ⚠️ App không có mật khẩu và chỉ mở trên chính máy tính đó (`127.0.0.1:5050`), người khác trong mạng không vào được.
