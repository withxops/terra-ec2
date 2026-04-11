#!/bin/bash

groupadd admins
useradd -g admins mohan
useradd -g admins navin
echo "Test@9876" | passwd --stdin mohan
echo "Test@9876" | passwd --stdin navin

echo "%admins ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers.d/mohan
  
# Change SSH port to 2222
sed -i 's/^#\?Port .*/Port 2222/' /etc/ssh/sshd_config
 
# Enable password authentication
sed -i 's/^#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config
sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config.d/50-cloud-init.conf
 
# Enable root login (uncomment it if it required)
#sed -i 's/^#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
#sed -i 's/^PermitRootLogin no/PermitRootLogin yes/' /etc/ssh/sshd_config
 
# Set root password (CHANGE THIS!)
#echo "Root@9876" | passwd --stdin root
 
# SELinux: allow port 2222
semanage port -a -t ssh_port_t -p tcp 2222 || semanage port -m -t ssh_port_t -p tcp 2222 
 
# Restart SSH service
systemctl restart sshd

yum install httpd -y
mkfs.xfs /dev/nvme1n1
vi /etc/fstab
echo "/dev/nvme1n1 /var/www/html/repos/ xfs defaults 0 0" >> /etc/fstab
systemctl daemon-reload
mkdir -p /var/www/html/repos
mount -a
cd /var/www/html/repos
mkdir appstream
mkdir baseos
reposync -p /var/www/html/repos/appstream/ --repoid=rhel-10-appstream-rhui-rpms --download-metadata --newest-only --download-path=/var/www/html/repos/appstream/
reposync -p /var/www/html/repos/baseos/ --repoid=rhel-10-baseos-rhui-rpms --download-metadata --newest-only --download-path=/var/www/html/repos/baseos/
restorecon -Rv /var/www/html/repos/
systemctl enable httpd --now
systemctl restart httpd