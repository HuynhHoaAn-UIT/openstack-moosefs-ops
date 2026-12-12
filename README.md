# Báo cáo triển khai MooseFS trên OpenStack

Nhóm triển khai MooseFS trên sáu máy Ubuntu gồm một Master kiêm Web GUI, một Metalogger, ba Chunkserver và một Client. Từ Client, nhóm tạo và đọc lại tệp trên cùng một thư mục `/mnt/mfs`. Giao diện quản trị ghi nhận đủ ba Chunkserver, tổng dung lượng 45 GiB và còn trống 37 GiB tại thời điểm kiểm tra.

## Kết quả triển khai

| Nội dung | Kết quả nhóm ghi nhận |
|---|---|
| Master và Metalogger | Master quản lý metadata. Nhật ký Metalogger ghi nhận đã nhận metadata phiên bản 5704 cùng hai tệp changelog từ Master. |
| Truy cập từ Client | Client mount MooseFS qua cổng 9421 với quyền đọc/ghi và đọc lại thành công tệp `kiemtra.txt`. |
| Phân bố dữ liệu | Tệp 80 MiB ở lớp 2CP gồm hai chunk. Mỗi chunk có hai bản sao hợp lệ trên hai máy khác nhau. Cả ba Chunkserver đều giữ dữ liệu của tệp. |
| Khả năng đọc khi có sự cố | Khi một Chunkserver dừng, 351/351 lượt đọc trong phép thử thành công. Trong lần thử dừng hai Chunkserver, một chunk mất cả hai bản sao đang online và thao tác đọc phải chờ. |

## Các phần của báo cáo

- [Hạ tầng và vai trò của sáu máy](openstack/README.md)
- [Cấu hình và kết quả triển khai MooseFS trên Linux](linux/runbook.md)
- [Phân bố bản sao, sự cố và hiệu năng](validation/README.md)
- [Ảnh minh chứng của nhóm](evidence/validation.md)
