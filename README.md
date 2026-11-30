# Dự Án Sáng Tạo Nội Dung "2 Đứa / Nga Trán Dô" (TikTok & Facebook Reels)

Kho lưu trữ toàn bộ chiến lược kênh, kho 39 ý tưởng, lịch đăng, lời thoại 12 tập Series Cấp 3, ứng dụng web theo dõi trên điện thoại và **Agent Dựng Video Chuẩn** (`.agent/skills/couple-video-producer/SKILL.md`).

## Cấu trúc dự án
- `.agent/skills/couple-video-producer/SKILL.md` — Quy chuẩn Agent tự động dựng video (tự kích hoạt khi mở dự án trên máy khác)
- `DuAn_Content_2Dua/`
  - `01_ChienLuoc_Kenh_2Dua.md` — Định vị kênh, công thức 2 nhân vật, đăng chéo TikTok & FB Reels
  - `02_Bo_39_YTuong_Video.md` & `Kho_YTuong_39_Video.csv` — Kho 39 ý tưởng & bảng theo dõi tiến độ
  - `03_LichDang_Thang1.md` — Lịch đăng 4 tuần đầu (Tập 1 -> Tập 4)
  - `04_KichBan_Mau_ChiTiet.md` — Kịch bản phân cảnh mẫu
  - `05_LoiThoai_Series_Cap3_12Tap.md` — Lời thoại đọc thu âm sạch trọn bộ 12 tập
  - `06_QuyChuan_Agent_DungVideo.md` — Hướng dẫn dùng Agent dựng video
  - `DuAn_Content_2Dua_App.html` & `Up_Web_Len_DienThoai/index.html` — Web app theo dõi quay/đăng trên điện thoại
  - `QuanLy_Video/` — Bộ 5 thư mục chia theo từng tập (`01` đến `05`)

## Cách lấy về tiếp tục làm việc trên máy ở nhà
1. Cài **Git** và **FFmpeg** (để Agent dựng video trực tiếp trên máy nhà):
   ```powershell
   winget install --id Git.Git -e
   winget install --id Gyan.FFmpeg -e
   ```
2. Kéo dự án về máy nhà:
   ```powershell
   git clone <LINK_REPO_CUA_BAN>
   ```
3. Mở thư mục vừa clone bằng Antigravity — **Agent Dựng Video (`couple-video-producer`)** sẽ tự động nhận diện và sẵn sàng dựng tiếp Tập 3, Tập 4... ngay lập tức!

> **Lưu ý về file video nặng (`.mov`, `.mp4`, `.m4a`):** GitHub giới hạn tối đa 100MB/file nên các file quay thô và video xuất đã được loại trừ trong `.gitignore` (cấu trúc thư mục vẫn giữ nguyên). Nếu cần chuyển clip quay thô sang máy nhà, hãy đồng bộ qua Google Drive / Zalo / USB.
