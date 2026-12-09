# Kết quả có trong báo cáo NT533 Lab 4

| Quan sát của nhóm | Nguồn trong báo cáo | Cách kiểm chứng khi dựng lại |
|---|---|---|
| GUI nhận metalogger và 3 chunkserver; tổng dung lượng 45 GiB | Mục 1b | Đối chiếu GUI với volume attachments trên OpenStack |
| Tệp 80 MiB chia thành hai chunk; mỗi chunk có hai bản VALID | Mục 1e | Đọc mfsfileinfo theo từng chunk và node |
| Tệp 256 MiB có 4 chunk; dung lượng vật lý xấp xỉ gấp đôi ở 2CP | Mục 2a | So sánh size và realsize trong mfsdirinfo |
| Với tệp thử 100 MB, đổi 1CP sang 3CP tại T+0,38 s; đủ ba bản tại T+0,74 s | Mục 2b | Ghi thời điểm đổi lớp và đầy đủ bản sao; 0,36 s là một phép đo của nhóm |
| Khi dừng hai node ở 2CP, một chunk mất toàn bộ bản online và thao tác đọc bị treo | Mục 2d | Tương quan trạng thái chunk với timeout đọc; metadata backup không thay thế bản sao dữ liệu |

## Các thay đổi Linux đã khảo sát

Nhóm đã thử cache directory entry trên client, vm.overcommit_memory=1 trên master, noatime và CAN_USE_MMAP trên chunkserver (mục 3b). Khi benchmark lại, ghi kích thước file, lớp lưu trữ, số vòng, trạng thái cache và độ phân tán giữa các lần đo. Thời gian trong bảng là kết quả từ báo cáo nhóm; chưa có lần đo mới cho template của repo.

Khi quay demo portfolio, đặt cạnh nhau: danh sách sáu VM/ba volume, lsblk + findmnt trên một chunkserver, systemctl + journalctl, và mfsfileinfo trước/sau sự cố. Ẩn token và khóa SSH.
