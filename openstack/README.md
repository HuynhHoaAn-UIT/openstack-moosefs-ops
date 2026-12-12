# Hạ tầng cụm MooseFS trên OpenStack

Nhóm bố trí sáu máy ảo theo bốn vai trò. Báo cáo ghi nhận địa chỉ nội bộ của Master, Metalogger và ba máy lưu dữ liệu. [Giai đoạn 1 — Ảnh triển khai OpenStack – sáu máy ảo trên Horizon](../evidence/images/horizon-instances.png)

| Máy | Vai trò và địa chỉ ghi nhận |
|---|---|
| `mfsmaster` | Quản lý metadata và cung cấp GUI. Metalogger và Client kết nối tới Master tại `192.168.8.160`. |
| `mfsmetalogger` | Nhận metadata và changelog tại `192.168.8.247`. |
| `mfschunk1` | Lưu bản sao chunk tại `192.168.8.127:9422`. |
| `mfschunk2` | Lưu bản sao chunk tại `192.168.8.184:9422`. |
| `mfschunk3` | Lưu bản sao chunk tại `192.168.8.129:9422`. |
| `mfsclient` | Mount hệ thống tệp tại `/mnt/mfs` để thực hiện các phép thử đọc và ghi. |

GUI của MooseFS ghi nhận tổng dung lượng 45 GiB trên ba Chunkserver. Tệp [cluster.yaml](cluster.yaml) trong repo mô tả mô hình tương ứng bằng OpenStack Heat, với sáu VM và ba volume Cinder có dung lượng mặc định 15 GiB mỗi volume.
