# Kết quả kiểm thử lưu trữ

## Phân bố bản sao ở lớp 2CP

Từ Client, nhóm ghi tệp 256 MiB và đối chiếu vị trí bản sao bằng `mfsfileinfo`. Tệp gồm bốn chunk 64 MiB. Cả tám bản sao đều có trạng thái `VALID`. [Giai đoạn 4 — Ảnh mfsfileinfo – vị trí hai bản sao của mỗi chunk](../evidence/images/chunk-replicas.png)

| Chunk | Hai máy giữ bản sao |
|---|---|
| 0 | mfschunk1 và mfschunk3 |
| 1 | mfschunk3 và mfschunk2 |
| 2 | mfschunk1 và mfschunk3 |
| 3 | mfschunk1 và mfschunk2 |

## Thay đổi lớp lưu trữ và dừng Chunkserver

| Phép thử | Quan sát trong lần đo của nhóm |
|---|---|
| Chuyển tệp 100 MB từ 1CP sang 3CP | Lớp lưu trữ thay đổi tại T+0,38 giây. Đến T+0,74 giây, mỗi chunk có đủ ba bản sao hợp lệ, tức 0,36 giây sau khi đổi lớp. |
| Dừng mfschunk1 | Cụm phát hiện sự cố sau 0,14 giây. Cả 351 lượt đọc đều thành công. Hai máy còn lại có đủ tám bản sao sau 25,75 giây, tính từ khi dừng node. |
| Dừng lần lượt mfschunk1 và mfschunk2 | Sau lần dừng thứ hai, chunk 1 mất cả hai bản sao đang online. Cụm còn ba trong tám bản sao và thao tác đọc bị treo trong khoảng quan sát. |

[Kiểm thử sự cố — Ảnh trạng thái cụm khi hai Chunkserver dừng](../evidence/images/two-node-outage.png)

## Hiệu năng khi ghi đồng thời

Trong phép thử của nhóm, thông lượng tăng từ 31,03 MiB/s lên mức cao nhất 34,43 MiB/s ở nhóm thử 2–4 client. Ở mức 8–16 client, kết quả quanh 30,18 MiB/s. Các số liệu mô tả tải ghi và cấu hình của lần thử trong báo cáo.
