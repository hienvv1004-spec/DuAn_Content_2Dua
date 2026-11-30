---
name: couple-video-producer
description: Automated Video Editor & Producer Agent for the "2 Đứa / Nga Trán Dô" TikTok & Facebook Reels channel. Use whenever the user drops raw video clips, voice-over recordings, or old photos into QuanLy_Video and asks to edit, render, review, or polish a new episode (Tập 2, Tập 3, D01, V01, C01, etc.).
---

# Couple Video Producer Agent — Quy Chuẩn Dựng Video TikTok & FB Reels

## Bối Cảnh Kênh & Thư Mục Làm Việc
- **Thư mục gốc dự án:** `D:\Vũ Vinh Hiển\1. TikTok\Content\DuAn_Content_2Dua\`
- **Cấu trúc đầu vào/đầu ra đồng bộ theo từng tập (`QuanLy_Video\`):**
  Mọi thư mục `01` đến `05` đều chia chung cùng tên thư mục con theo tập (`<TenTap>`, VD: `Tập 1 series cấp 3`, `Tập 2 series cấp 3`, `D01_TestTriNho`...):
  - `01_QuayTho_Raw\<TenTap>\` — Clip quay thô từ điện thoại của đúng tập đó
  - `02_ThuAm_Voice\<TenTap>\` — File thu âm lời thoại của đúng tập đó
  - `05_AnhCu_TuLieu\<TenTap>\` — Ảnh cũ cấp 3 / ảnh tư liệu của đúng tập đó
  - `03_ChoDuyet_ThanhPham\<TenTap>\` — Xuất bản dựng thành phẩm `<Ma>_<Ten>_v1.mp4` chờ duyệt (giọng sạch 100% không nhạc nền để người dùng tự thêm nhạc trên CapCut)
  - `04_DaDang\<TenTap>\` — Lưu video hoàn chỉnh sau khi đã đăng
  *(Khi bắt đầu tập mới chưa có thư mục con ở `03`/`04`/`05`, Agent tự tạo đồng bộ luôn).*
- **Công cụ trên máy:**
  - `FFmpeg` / `FFprobe`: `C:\Users\Lenovo\AppData\Local\Microsoft\WinGet\Packages\Gyan.FFmpeg_Microsoft.Winget.Source_8wekyb3d8bbwe\ffmpeg-9.1-full_build\bin\`

---

## Quy Trình 6 Bước Bắt Buộc Khi Dựng Mọi Video Mới

### Bước 1: Quét & Kiểm Định Tư Liệu (Không bao giờ dựng mù!)
1. Chạy `ffprobe` kiểm tra tất cả file trong `01_QuayTho_Raw`, `02_ThuAm_Voice`, `05_AnhCu_TuLieu`.
2. Xuất **contact-sheet có mốc giây** (`fps=1/3` hoặc `fps=1/4` kèm `drawtext` giây) cho các clip quay thô và **xem trực tiếp bằng `read_file`** để chọn đúng khoảnh khắc đẹp, biểu cảm dễ thương, loại bỏ toàn bộ đoạn vụng/cài đặt/leo trèo không đẹp.
3. Chuyển các bản thu âm sang `.mp3` gọn và **nghe trực tiếp bằng `read_file`** để:
   - Chọn bản thu tốt nhất (nếu có nhiều take).
   - Nắm chính xác từng câu nói thực tế (không giả định theo kịch bản cũ vì người dùng có thể đọc sáng tạo hơn!).

### Bước 2: Xử Lý Âm Thanh Chuẩn Studio TikTok (Voice + BGM + SFX)
1. **Tắt 100% âm thanh tạp từ clip quay thô** (trừ các đoạn cố tình quay thoại trực tiếp).
2. **Lọc sạch giọng thu âm:**
   - `highpass=f=95,lowpass=f=13000`
   - Khử ồn nền: `afftdn=nr=14:nf=-28:tn=1`
   - Cắt khoảng lặng thừa an toàn (KHÔNG mất chữ): `silenceremove=start_periods=1:start_duration=0.04:start_threshold=-41dB:stop_periods=-1:stop_duration=0.22:stop_threshold=-41dB:stop_silence=0.08`
   - Tốc độ đọc cuốn hút, mục tiêu **60–90 giây** cho clip kể chuyện: `atempo=1.25` đến `1.32` (kiểm tra nghe thử để không bị giọng chipmunk).
   - Cắt sạch tiếng xì phòng trong khoảng nghỉ: `agate=threshold=-38dB:ratio=4:attack=10:release=160:range=-24dB`
   - EQ giọng ấm & truyền cảm: `equalizer=f=220:t=q:w=1.2:g=2.6,equalizer=f=3200:t=q:w=1.4:g=2.2,equalizer=f=7500:t=q:w=1.5:g=1.0`
   - Nén & chuẩn âm lượng loa điện thoại: `acompressor=threshold=-20dB:ratio=2.8:attack=12:release=140:makeup=3.4dB,loudnorm=I=-14.5:TP=-1.2:LRA=8`
3. **Quy tắc nhạc nền (MẶC ĐỊNH KHÔNG CHÈN NHẠC NỀN):**
   - **TUYỆT ĐỐI KHÔNG tự chèn nhạc nền hay hiệu ứng nhạc vào video** — người dùng sẽ tự chọn và thêm nhạc nền theo đúng gu trên CapCut sau khi nhận bản dựng sạch từ Agent.
   - Chỉ xuất **100% giọng nói đã lọc sạch tạp âm & tiếng xì phòng** (trừ khi người dùng yêu cầu cụ thể ghép 1 file nhạc riêng nào đó).
   - **Bắt buộc nghe thử bản giọng sạch cuối cùng bằng `read_file`** để đảm bảo không bị mất chữ, không rè và không còn tiếng xì nền trước khi ghép vào video!

### Bước 3: Nhịp Dựng & Xử Lý Màu Sáng Hồng Tươi Tắn (Thuần YUV Nhanh)
- **Khung hình chuẩn:** `1080x1920`, `30fps`, `yuv420p`, `libx264 -preset veryfast -crf 20 -movflags +faststart`.
- **Luôn đặt `fps=30` ngay sau `setpts` và dùng `eq` thuần YUV** (tránh `colorbalance`/`hqdn3d` gây chậm RGB) để render xong dưới 60–90 giây:
  - *Cảnh cận mặt / buổi tối đèn công viên (khử ám xanh, sáng hồng da):* `eq=brightness=0.07:contrast=1.06:saturation=1.15:gamma=1.12:gamma_r=1.08:gamma_g=0.98:gamma_b=1.03`
  - *Cảnh ban ngày:* `eq=brightness=0.04:contrast=1.06:saturation=1.16:gamma=1.06`
  - *Cảnh tối / ngoài trời thiếu sáng:* `eq=brightness=0.10:contrast=1.08:saturation=1.18:gamma=1.24:gamma_r=1.06:gamma_g=0.99:gamma_b=1.02`
- **Nhịp cắt chuẩn giữ chân người xem:**
  - Mỗi cảnh dài **6–13 giây**, chuyển cảnh bằng `xfade=transition=fade:duration=0.35`.
  - Cảnh vận động/toàn cảnh tua nhanh **4x–6x**; cảnh khoảnh khắc tình cảm/cao trào giữ **1.0x–1.2x** và zoom cận `1.25x–1.35x` vào chủ thể.
- **Chèn ảnh cũ tư liệu (nếu có trong `05_AnhCu_TuLieu`):** Ghép khung Polaroid viền trắng gọn gàng trong 3–4 giây đúng lúc lời thoại nhắc tới kỷ niệm cấp 3.

### Bước 4: Quy Chuẩn Chữ & Phụ Đề Tối Giản Chuẩn Gu TikTok/Reels
- **TUYỆT ĐỐI KHÔNG dùng các hộp chữ nền đen thừa thãi (`BorderStyle=3`) chạy giữa/đầu video** (người dùng không thích, gây rối khung hình).
- **Mở đầu (0:00 – 0:04.8):** Chỉ hiện chữ Hook mở đầu không khung nền đen (viền chữ mềm + bóng đổ rõ), cỡ `HookSub=42`, `HookTitle=66` màu vàng ấm.
- **Nhãn tập nhỏ góc trên trái (`BadgeSmall=30`):** Rất gọn, độ mờ nhẹ `Tập X • Nga Trán Dô`.
- **Phụ đề lời thoại chính:**
  - Chạy `silencedetect` trên bản giọng sạch để canh chuẩn từng câu thoại thực tế.
  - Phông chữ **to, rõ, dễ đọc trên điện thoại**: `Segoe UI` Bold, `Sub=62` (trắng), `Highlight=66` (vàng ấm `&H0075ECFF` cho câu đắt giá/CTA), `Outline=4.8`, `Shadow=2.5`, ngắt tối đa 2 dòng ngắn.
  - Vị trí an toàn chuẩn TikTok & FB Reels: `MarginV=370`, `MarginL=65`, `MarginR=115` (không bị che bởi caption dưới đáy hay cột nút Tim/Bình luận bên phải).

### Bước 5: Kiểm Tra Chất Lượng (QC) Bắt Buộc Trước Khi Bàn Giao
1. Trích xuất 5–6 khung hình đại diện (`qc_strip.jpg`) từ file `.mp4` vừa xuất và **xem trực tiếp bằng `read_file`** để kiểm tra:
   - Không có hộp chữ đen thừa, không lỗi dấu tiếng Việt, không che mặt chủ thể.
   - Khuôn mặt tươi sáng, rõ nét ở cả cảnh tối lẫn cảnh sáng.
   - Khớp đúng cảnh đẹp (không lẫn khung hình lỗi).
2. Kiểm tra thông số bằng `ffprobe` (`1080x1920`, `30fps`, `h264`, `aac`, đúng thời lượng mục tiêu).

### Bước 6: Bàn Giao Kèm Bộ Đăng Chuẩn (Ready-to-Post)
- Báo đường dẫn file thành phẩm trong `03_ChoDuyet_ThanhPham\`.
- Gửi kèm **Caption TikTok + Hashtag**, **Caption Facebook Reels**, **Bình luận ghim** và nhận xét ngắn (có gì tốt/cần lưu ý cho tập tiếp theo).
- Khi người dùng chốt đã đăng, cập nhật trạng thái trong `Kho_YTuong_39_Video.csv`.
