# Kết quả triển khai cụm MooseFS trên Linux

## Môi trường và phiên bản

Nhóm sử dụng sáu máy Ubuntu trên OpenStack. Trên `mfsmaster`, nhóm cấu hình kho MooseFS 4.x cho Ubuntu 24.04 (Noble) trong `/etc/apt/sources.list.d/moosefs.list`. Kết quả `dpkg-query` xác nhận ba gói `moosefs-master`, `moosefs-gui` và `moosefs-cli` đều ở phiên bản `4.59.2-1`, trạng thái `install ok installed`.

## Master và Web GUI

Trên Master, dịch vụ MooseFS và dịch vụ Web GUI đều đang chạy và được bật khi khởi động máy. Trong `mfsexports.cfg`, nhóm ghi nhận hai quy tắc cấp quyền đọc/ghi đường dẫn `/` cho mạng `192.168.8.0/24`. Hai dòng có giá trị ánh xạ root lần lượt là `999:999` và `0:0`. Thư mục `/var/lib/mfs` chứa hai bản sao metadata là `metadata.mfs.back` và `metadata.mfs.back.1`.

Trang Status của GUI trên cổng 9425 hiển thị `Data: Normal` và `Servers: Normal`. Master ghi nhận một Metalogger và ba Chunkserver. Tổng dung lượng hiển thị là 45 GiB, trong đó 37 GiB còn trống.

## Metalogger

Trong `mfsmetalogger.cfg`, nhóm đặt `MASTER_HOST = 192.168.8.160`, địa chỉ nội bộ của Master. Dịch vụ trên `mfsmetalogger` ở trạng thái `active (running)`. Nhật ký ghi nhận máy đã tải 4.396 byte metadata phiên bản 5704 cùng hai tệp changelog. Trong `/var/lib/mfs/` có bản sao `metadata_ml.mfs.back` và nhật ký `changelog_ml.0.mfs`. [Giai đoạn 3 — Ảnh Metalogger kết nối Master và nhận metadata](../evidence/images/metalogger-service.png)

## Ba Chunkserver

Nhóm ghi nhận cả `mfschunk1`, `mfschunk2` và `mfschunk3` trên GUI của Master. Trên `mfschunk2`, kết quả kiểm tra cho thấy dịch vụ đang hoạt động, nhãn trong `mfschunkserver.cfg` là `B` và đường dẫn lưu chunk trong `mfshdd.cfg` là `/mnt/mfschunks`. Trên `mfschunk3`, nhóm ghi nhận phiên bản `4.59.2-1`, nhãn `C` và cùng đường dẫn lưu trữ. [Giai đoạn 2 — Ảnh cấu hình mfschunk2 – nhãn B và thư mục lưu chunk](../evidence/images/chunkserver-storage.png)

## Client và kết quả đọc ghi

Trên `mfsclient`, kết quả `findmnt` xác nhận MooseFS đã được mount tại `/mnt/mfs` qua Master `192.168.8.160:9421` với quyền đọc/ghi. Nhóm tạo tệp `kiemtra.txt` tại đây và đọc lại thành công. [Giai đoạn 4 — Ảnh Client mount MooseFS tại /mnt/mfs](../evidence/images/client-mount.png)

Với tệp thử 80 MiB thuộc lớp 2CP, nhóm ghi nhận hai chunk. Mỗi chunk có hai bản sao hợp lệ trên hai Chunkserver khác nhau. Xét cả tệp, dữ liệu hiện diện trên cả ba Chunkserver. [Kết quả phân bố bản sao](../validation/README.md)
