# Ảnh minh chứng triển khai và kiểm thử

| Ảnh trong báo cáo | Kết quả thể hiện |
|---|---|
| Horizon, trang 3 | Các máy ảo của cụm và địa chỉ mạng trên OpenStack. |
| Metalogger, trang 7 | Trạng thái dịch vụ và nhật ký nhận metadata từ Master. |
| Chunkserver, trang 8 | Dịch vụ đang hoạt động trên mfschunk2, nhãn B và đường dẫn lưu dữ liệu. |
| Client, trang 9 | MooseFS được mount vào `/mnt/mfs`. |
| Bản sao, trang 10 | Vị trí các bản sao của tệp thử 256 MiB ở lớp 2CP. |
| Sự cố, trang 21 | Trạng thái thiếu dữ liệu khi hai Chunkserver dừng. |

### Các máy ảo trên OpenStack

![Giai đoạn 1 — Ảnh triển khai OpenStack – sáu máy ảo trên Horizon](images/horizon-instances.png)

### Metalogger nhận metadata từ Master

![Giai đoạn 3 — Ảnh Metalogger kết nối Master và nhận metadata](images/metalogger-service.png)

### Nhãn và thư mục lưu chunk trên mfschunk2

![Giai đoạn 2 — Ảnh cấu hình mfschunk2 – nhãn B và thư mục lưu chunk](images/chunkserver-storage.png)

### MooseFS trên máy Client

![Giai đoạn 4 — Ảnh Client mount MooseFS tại /mnt/mfs](images/client-mount.png)

### Bốn chunk của tệp 256 MiB

![Giai đoạn 4 — Ảnh mfsfileinfo – vị trí hai bản sao của mỗi chunk](images/chunk-replicas.png)

### Trạng thái cụm khi hai Chunkserver dừng

![Kiểm thử sự cố — Ảnh trạng thái cụm khi hai Chunkserver dừng](images/two-node-outage.png)
