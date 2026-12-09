# Cấp phát và đối soát VM

Điều kiện: có OpenStack CLI với plugin Heat, Keystone session, Nova, Neutron và Cinder. Cần mạng tenant đã định tuyến, SSH key pair, đường vào mạng qua VPN/bastion và outbound APT. Chọn flavor thực có trong quota. Sáu VM flavor 2 GiB cần 12 GiB RAM; ba volume mặc định cần 45 GiB Cinder, chưa tính boot disk.

```bash
openstack extension list --network
openstack quota show
openstack network list
openstack image list
openstack flavor list
openstack keypair list
cp openstack/example.env.yaml local.env.yaml
# Điền tên/ID thực và CIDR nguồn SSH vào local.env.yaml
openstack orchestration template validate -t openstack/cluster.yaml -e local.env.yaml
openstack stack create -t openstack/cluster.yaml -e local.env.yaml --wait nt533-moosefs
openstack stack resource list nt533-moosefs
openstack stack output show nt533-moosefs mfsmaster_ip
openstack server show mfschunk1 -c status -c addresses -c volumes_attached
openstack volume show mfschunk1_disk -c id -c status -c attachments
```

Nếu stack báo CREATE_FAILED, dùng `openstack stack failures list nt533-moosefs --long` để tìm resource đầu tiên lỗi. Đối chiếu quota, trạng thái mạng và volume trước khi thử lại. Dùng IP tenant qua VPN hoặc bastion. Mở GUI bằng SSH tunnel: `ssh -L 9425:localhost:9425 ubuntu@MASTER_IP`, rồi mở http://localhost:9425/mfs.cgi.

Heat giữ lại ba volume dữ liệu khi xóa stack. Trước khi dọn lab, ghi ID volume và quyết định riêng việc giữ/xóa dữ liệu chunk.
