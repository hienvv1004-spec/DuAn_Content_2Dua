# QUY CHUẨN AGENT DỰNG VIDEO — KÊNH "2 ĐỨA / NGA TRÁN DÔ"

Từ giờ, mỗi khi hai bạn quay xong tập mới, bạn **không cần hướng dẫn lại từ đầu** — Agent dựng video đã được lưu chuẩn trong hệ thống (`.agent/skills/couple-video-producer/SKILL.md`) kèm bộ công cụ tạo nhạc nền tại `Video_Agent_Tools/`.

---

## 1. Một Video TikTok / Facebook Reels Cặp Đôi Triệu View Cần Có Gì? (So Sánh & Đã Bổ Sung)

| Yếu tố chuẩn kênh triệu view | Đã có & đã chuẩn hóa trong Agent (`v3`) | Ghi chú để tập sau càng bứt phá |
|---|---|---|
| **1. Hook 3 giây đầu mạnh** | Chữ tiêu đề mở đầu sạch không nền đen + mở thẳng cảnh cận mặt 2 đứa tươi cười | Từ Tập 2 trở đi, lúc thu âm hãy **đọc câu gây tò mò trước** rồi mới chào tên để giữ >75% người lạ ở lại |
| **2. Độ dài gọn & nhịp nhanh** | Tự cắt khoảng lặng thừa, tổng video **~1 phút 15 – 1 phút 26 giây**, chuyển cảnh mỗi 6–13 giây | Giữ nhịp nhanh cho cảnh vận động (4x–6x), chậm tự nhiên (1.0x–1.2x) cho khoảnh khắc tình cảm |
| **3. Giọng sạch không tạp âm** | Tắt 100% âm video thô + Lọc ồn + Noise Gate cắt sạch tiếng xì phòng + EQ giọng ấm gần gũi | Nên thu trong phòng kín, đặt điện thoại cách miệng 15–20cm để giọng tự nhiên nhất |
| **4. Nhạc nền theo gu TikTok** | **Agent KHÔNG chèn nhạc sẵn** — xuất bản giọng sạch 100% để bạn tự chọn nhạc nền yêu thích trên CapCut (hạ âm lượng nhạc ~8–12%) | Giúp bạn linh hoạt bắt đúng nhạc trend TikTok/Reels nhất |
| **5. Khung hình sáng & sạch sẽ** | Khử ám xanh đèn tối, nâng sáng hồng khuôn mặt; **bỏ sạch hộp chữ nền đen thừa ở trên đầu** | Khi quay buổi tối nên chọn chỗ có đèn chiếu xéo vào mặt hoặc quay chiều nắng nhẹ 16h–17h30 |
| **6. Phụ đề to rõ đúng vùng an toàn** | Font to 62–66px, viền đậm dễ đọc, tô vàng câu đắt giá, né hoàn toàn nút Tim/Caption của TikTok & FB | Agent tự canh thời gian phụ đề khớp từng hơi thở |
| **7. Ảnh tư liệu thật (Polaroid)** | Đã thiết kế sẵn luồng tự động chèn ảnh cũ 3–4 giây | **Đang còn thiếu ở Tập 1:** Chỉ cần bạn thả 1–2 ảnh lớp 11–12 vào `05_AnhCu_TuLieu` là Agent chèn khung ảnh kỷ niệm siêu hút view! |

---

## 2. Cách Dùng Agent Cho Các Tập Tiếp Theo (Chỉ Mất 30 Giây)

1. **Thả nguyên liệu vào đúng 3 thư mục** trong `QuanLy_Video\`:
   - Video quay thô -> `01_QuayTho_Raw\<Tên tập>\` *(VD: `Tập 1 series cấp 3`, `Tập 2 series cấp 3`... — Agent tự động lấy đúng file trong thư mục con của tập bạn yêu cầu)*
   - File ghi âm giọng đọc -> `02_ThuAm_Voice\<Tên tập>\` *(hoặc đặt tên có mã tập như `Tap2_Voice.m4a`)*
   - Ảnh cũ cấp 3 *(nếu có)* -> `05_AnhCu_TuLieu\`
2. **Nhắn 1 câu ngắn cho Agent**, ví dụ:
   > *"Dựng giúp tôi Tập 2 (S02) theo chuẩn Agent — chú ý lấy đoạn 2 đứa cười ở quán nước làm điểm nhấn, thời lượng khoảng 1 phút 15 giây."*
3. **Agent tự động chạy trọn gói 6 bước:** Soi toàn bộ khung hình chọn góc đẹp nhất -> Nghe lọc giọng tốt nhất -> Làm sạch tạp âm (KHÔNG chèn nhạc nền) -> Dựng 9:16 sáng hồng không hộp chữ đen thừa + phụ đề chữ to -> Tự kiểm tra khung hình QC -> Xuất vào `03_ChoDuyet_ThanhPham\` kèm bộ **Caption + Hashtag + Bình luận ghim**. Bạn chỉ cần đưa vào CapCut thêm đúng bài nhạc nền bạn thích (~8–12%) là xong!
