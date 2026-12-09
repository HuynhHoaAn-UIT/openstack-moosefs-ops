# Storage validation evidence

| Recorded observation | Evidence reference | Cách kiểm chứng khi dựng lại |
|---|---|---|
| GUI nhận metalogger và 3 chunkserver; tổng dung lượng 45 GiB | Mục 1b | Đối chiếu GUI với volume attachments trên OpenStack |
| Tệp 80 MiB chia thành hai chunk; mỗi chunk có hai bản VALID | Mục 1e | Đọc mfsfileinfo theo từng chunk và node |
| Tệp 256 MiB có 4 chunk; dung lượng vật lý xấp xỉ gấp đôi ở 2CP | Mục 2a | So sánh size và realsize trong mfsdirinfo |
| Với tệp thử 100 MB, đổi 1CP sang 3CP tại T+0,38 s; đủ ba bản tại T+0,74 s | Mục 2b | Ghi thời điểm đổi lớp và đầy đủ bản sao; 0,36 s là một phép đo được ghi nhận |
| Khi dừng hai node ở 2CP, một chunk mất toàn bộ bản online và thao tác đọc bị treo | Mục 2d | Tương quan trạng thái chunk với timeout đọc; metadata backup không thay thế bản sao dữ liệu |

## Các thay đổi Linux đã khảo sát

Các điều chỉnh đã được thử cache directory entry trên client, vm.overcommit_memory=1 trên master, noatime và CAN_USE_MMAP trên chunkserver (mục 3b). Khi benchmark lại, ghi kích thước file, lớp lưu trữ, số vòng, trạng thái cache và độ phân tán giữa các lần đo. Thời gian trong bảng là kết quả từ bộ ảnh kiểm chứng; chưa có lần đo mới cho template của repository.

Khi quay demo portfolio, đặt cạnh nhau: danh sách sáu VM/ba volume, lsblk + findmnt trên một chunkserver, systemctl + journalctl, và mfsfileinfo trước/sau sự cố. Ẩn token và khóa SSH.

## Ảnh thực hành từ bộ ảnh kiểm chứng

### Cấp VM trên OpenStack

Horizon liệt kê các instance của môi trường kiểm thử cùng địa chỉ và trạng thái. Đây là góc nhìn hạ tầng trước khi kiểm tra từng dịch vụ Linux. Nguồn: bộ ảnh kiểm chứng, trang 3.

![Cấp VM trên OpenStack](images/horizon-instances.png)

### Kiểm tra metalogger bằng systemd

Terminal cho thấy trạng thái dịch vụ và nhật ký kết nối tới master để nhận metadata, changelog. Nguồn: bộ ảnh kiểm chứng, trang 7.

![Kiểm tra metalogger bằng systemd](images/metalogger-service.png)

### Kiểm tra nơi lưu chunk

Trên chunkserver, nhóm kiểm tra gói cài đặt, trạng thái daemon, nhãn và đường dẫn /mnt/mfschunks trong cấu hình. Nguồn: bộ ảnh kiểm chứng, trang 8.

![Kiểm tra nơi lưu chunk](images/chunkserver-storage.png)

### Xác nhận FUSE mount trên client

Kết quả findmnt cho biết nguồn mount, đường dẫn /mnt/mfs và loại filesystem mà client đang sử dụng. Nguồn: bộ ảnh kiểm chứng, trang 9.

![Xác nhận FUSE mount trên client](images/client-mount.png)

### Đọc vị trí bản sao theo từng chunk

Với tệp 256 MiB ở lớp 2CP, mfsfileinfo liệt kê bốn chunk cùng địa chỉ và trạng thái từng bản sao. mfsdirinfo bổ sung số liệu dung lượng. Nguồn: bộ ảnh kiểm chứng, trang 10.

![Đọc vị trí bản sao theo từng chunk](images/chunk-replicas.png)

### Quan sát cụm khi hai chunkserver dừng

GUI hiển thị cảnh báo dữ liệu thiếu và các node bất thường trong kịch bản lỗi hai node. Xem mục 2d của báo cáo để đối chiếu với hiện tượng treo đọc. Nguồn: bộ ảnh kiểm chứng, trang 21.

![Quan sát cụm khi hai chunkserver dừng](images/two-node-outage.png)
