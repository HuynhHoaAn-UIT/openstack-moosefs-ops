# Báo cáo triển khai MooseFS trên OpenStack

Nhóm triển khai MooseFS trên sáu máy Ubuntu gồm một Master kiêm Web GUI, một Metalogger, ba Chunkserver và một Client. Từ Client, nhóm tạo và đọc lại tệp trên cùng một thư mục `/mnt/mfs`. Giao diện quản trị ghi nhận đủ ba Chunkserver, tổng dung lượng 45 GiB và còn trống 37 GiB tại thời điểm kiểm tra.

## Bốn giai đoạn triển khai

| Giai đoạn | Thành phần và công việc | Ảnh minh chứng |
|---|---|---|
| 1. Dựng hạ tầng | Sáu VM Ubuntu trên OpenStack đảm nhiệm bốn vai trò MooseFS. | [Ảnh triển khai OpenStack trên Horizon](evidence/images/horizon-instances.png) |
| 2. Cấu hình node | Chunkserver lưu dữ liệu tại `/mnt/mfschunks`. Trên `mfschunk2`, cấu hình ghi nhận nhãn B. | [Ảnh cấu hình Chunkserver](evidence/images/chunkserver-storage.png) |
| 3. Xác nhận kết nối | Master nhận đủ ba Chunkserver. Nhật ký Metalogger ghi nhận kết nối tới Master và nhận metadata. | [Ảnh nhật ký Metalogger](evidence/images/metalogger-service.png) |
| 4. Kiểm thử từ Client | Client mount tại `/mnt/mfs`. Với tệp thử 256 MiB ở lớp 2CP, mỗi chunk có hai bản sao hợp lệ. | [Ảnh mount](evidence/images/client-mount.png) · [Ảnh vị trí bản sao](evidence/images/chunk-replicas.png) |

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
