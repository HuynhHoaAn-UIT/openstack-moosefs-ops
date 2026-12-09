# Đưa dịch vụ lên theo thứ tự phụ thuộc

## 1. Nhận diện máy và thiết bị

Lấy địa chỉ từ stack outputs, khai báo tên sáu node trong DNS nội bộ hoặc /etc/hosts trên từng máy. Chạy `hostnamectl`, `ip -br a`, `getent hosts mfsmaster`. Cài repo APT MooseFS 4.x có chữ ký theo [hướng dẫn của MooseFS cho Ubuntu Noble](https://moosefs.com/download/), chạy apt update và dùng apt-cache policy để kiểm tra nguồn/candidate trước khi cài.

## 2. Master

Cài moosefs-master, moosefs-gui và moosefs-cli bằng apt. Kiểm tra các file mẫu do gói cung cấp bằng `dpkg -L moosefs-master`. Khởi tạo mfsmaster.cfg và mfsexports.cfg từ mẫu khi chưa có cấu hình. Trong /etc/mfs/mfsexports.cfg, cấp quyền cho đúng subnet client (ví dụ dưới đây dùng subnet của môi trường tham chiếu):

```text
192.168.8.0/24 / rw,maproot=999:999
```

Dùng UID/GID phù hợp trên client để ghi vào thư mục đã cấp quyền. Trên bản cài mới, nếu gói cung cấp /var/lib/mfs/metadata.mfs.empty và chưa có metadata.mfs hay metadata backup, khởi tạo theo hướng dẫn gói. Giữ nguyên metadata của cụm đã chạy. Chạy `sudo systemctl enable --now moosefs-master moosefs-cgiserv`; kiểm tra `systemctl status moosefs-master moosefs-cgiserv` và `ss -lnt` (9419–9421, GUI 9425).

## 3. Metalogger

Cài moosefs-metalogger. Trong /etc/mfs/mfsmetalogger.cfg đặt MASTER_HOST = mfsmaster. Bật bằng `sudo systemctl enable --now moosefs-metalogger`; restart nếu vừa đổi cấu hình của service đang chạy. Đối chiếu `journalctl -u moosefs-metalogger -n 30` với `sudo ls -lt /var/lib/mfs/`. Tìm cả metadata_ml.mfs.back và changelog_ml.*.mfs.

## 4. Ba chunkserver

Trên từng VM, đối chiếu ID Cinder với `lsblk -o NAME,SIZE,TYPE,SERIAL,FSTYPE,MOUNTPOINTS`. Xem dấu filesystem bằng `sudo wipefs --no-act /dev/DEVICE`. Chỉ với **volume dữ liệu mới, trống, đã nhận diện đúng**, tạo ext4 bằng `sudo mkfs.ext4 /dev/DEVICE`. Lấy UUID bằng blkid rồi thêm đúng một dòng vào /etc/fstab:

```fstab
UUID=REPLACE_WITH_DATA_UUID /mnt/mfschunks ext4 defaults,noatime 0 2
```

Cài moosefs-chunkserver. Chạy mkdir -p /mnt/mfschunks, findmnt --verify, systemctl daemon-reload, mount /mnt/mfschunks với sudo. Xác nhận `findmnt -M /mnt/mfschunks` đúng volume rồi mới chown mfs:mfs cho thư mục đã mount. Trong /etc/mfs/mfshdd.cfg khai báo /mnt/mfschunks, trong mfschunkserver.cfg đặt MASTER_HOST = mfsmaster.

Cài drop-in bên dưới để systemd đợi mount trước khi daemon ghi chunk:

```bash
sudo install -D -m 644 linux/chunk-mount.conf /etc/systemd/system/moosefs-chunkserver.service.d/chunk-mount.conf
sudo systemctl daemon-reload
sudo systemctl enable --now moosefs-chunkserver
sudo systemctl restart moosefs-chunkserver
journalctl -u moosefs-chunkserver -n 30
```

## 5. Client

Cài moosefs-client và moosefs-cli. Chạy `sudo mkdir -p /mnt/mfs`, `sudo mfsmount /mnt/mfs -H mfsmaster`, `findmnt -M /mnt/mfs`. Tạo thư mục kiểm thử có quyền ghi cho tài khoản thử nghiệm theo UID/GID export. Từ client chạy bài kiểm tra trong validation/. Nếu mount lỗi, kiểm tra phân giải tên master, đường TCP 9421 và CIDR trong mfsexports.cfg; nếu đọc treo, kiểm tra thêm TCP 9422 đến chunkserver và số bản sao VALID.
