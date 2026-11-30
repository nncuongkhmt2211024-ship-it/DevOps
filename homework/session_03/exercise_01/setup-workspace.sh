#!/bin/bash

# 1. Tạo user mới rikkeilms với thư mục home và shell mặc định /bin/bash
sudo useradd -m -s /bin/bash rikkeilms

# 2. Tạo thư mục làm việc của service tại /opt/rikkei/course-service
sudo mkdir -p /opt/rikkei/course-service

# 3. Chuyển quyền sở hữu (owner & group) sang rikkeilms
sudo chown -R rikkeilms:rikkeilms /opt/rikkei/course-service

# 4. Phân quyền chỉ chủ sở hữu có quyền ghi và thực thi (drwxr-xr-x)
sudo chmod 755 /opt/rikkei/course-service

# 5. Kiểm tra lại kết quả phân quyền
ls -ld /opt/rikkei/course-service