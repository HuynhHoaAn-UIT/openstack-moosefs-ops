# Vận hành MooseFS trên 6 VM OpenStack

Lab NT533 · Distributed File System · Ubuntu 24.04 · MooseFS 4.x

Repo tái dựng cách cấp VM, đưa filesystem phân tán vào hoạt động và tìm nguyên nhân khi ứng dụng đọc file bị treo. Báo cáo Lab 4 của nhóm ghi nhận MooseFS 4.59.2-1, ba chunkserver và dung lượng cụm 45 GiB. Các template, script và runbook ở đây được biên soạn lại cho portfolio.

| VM | Vai trò Linux | Dấu hiệu vận hành đúng |
|---|---|---|
| mfsmaster | Master metadata, GUI | systemd chạy, GUI hiển thị 3 chunkserver |
| mfsmetalogger | Đồng bộ metadata và changelog | Nhật ký có kết nối master, metadata_ml.mfs.back được cập nhật |
| mfschunk1–3 | Mỗi node có một đĩa dữ liệu riêng | Đĩa mount đúng UUID, daemon ghi chunk, mfsfileinfo cho thấy VALID copies |
| mfsclient | FUSE client | /mnt/mfs có kiểu fuse, đọc lại đúng checksum |

## Trình tự demo

1. [Cấp VM và volume](openstack/README.md). Ghi lại ID VM, IP nội bộ và volume gắn cho từng chunkserver.
2. [Cấu hình Linux theo vai trò](linux/runbook.md). Kiểm tra từ block device, mount, quyền sở hữu đến trạng thái service.
3. [Chạy kiểm tra replication](drills/README.md) từ client. Dừng một chunkserver trong lab, đối chiếu checksum, vị trí bản sao và nhật ký khi node trở lại.
4. [Đối chiếu kết quả của nhóm](evidence/lab-results.md). Tách số liệu trong báo cáo khỏi kết quả mỗi lần chạy mới.

Đề tài nhóm NT533.R12.2 có Hòa Ân tham gia. Khi dùng cho CV, ghi rõ phần cá nhân trực tiếp dựng hoặc demo lại. Repo giữ các kết quả nguồn ở cấp nhóm.
