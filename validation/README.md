# Chunkserver interruption and recovery

1. Chạy `validation/replication.sh /mnt/mfs/WRITABLE_MOUNT_DIR` trên client. Lưu checksum trên máy quản trị. Kiểm tra mfsfileinfo đến khi mỗi chunk có hai bản VALID trên hai node khác nhau. Script chỉ tạo một thư mục thử riêng.
2. Từ mfsfileinfo chọn một node thật sự giữ bản sao. Trên node đó chạy `sudo systemctl stop moosefs-chunkserver`; ghi thời điểm bằng date -Is. Các node còn lại giữ nguyên.
3. Trên client xem lại mfsfileinfo. Từ client mới mount hoặc phiên đã remount trong đợt kiểm thử, dùng `timeout 30 sha256sum /mnt/mfs/.../probe.bin` để đối chiếu hash ban đầu. Exit 124 nghĩa là quá thời gian, cần lưu lại thay vì báo thành công. Ghi số bản sao theo từng chunk qua các lần kiểm tra.
4. Trên node đã dừng chạy `sudo systemctl start moosefs-chunkserver`. Theo dõi journalctl -u moosefs-chunkserver, GUI và mfsfileinfo cho đến khi cụm ổn định. Kiểm tra checksum lần cuối.
5. Thử re-replication riêng bằng `mfssetsclass 3CP /mnt/mfs/.../probe.bin` khi cả ba node khỏe; đo đến lúc **từng chunk** có ba bản VALID. So sánh với kết quả trong bằng chứng vận hành.
