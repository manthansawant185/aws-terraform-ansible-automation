resource "aws_instance" "aws_ansible_controller" {
  ami                         = "ami-0b536f690ea18620e"
  subnet_id                   = aws_subnet.ansible_subnet.id
  instance_type               = "t3.micro"
  key_name                    = "ansible_key"
  vpc_security_group_ids      = [aws_security_group.ansible_sg.id]
  associate_public_ip_address = true
  user_data_replace_on_change = true
  depends_on = [
    aws_instance.aws_ansible_node1,
    aws_instance.aws_ansible_node2,
    aws_instance.aws_ansible_node3
  ]

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install ansible -y
    yum install sshpass -y
    yum install git -y
    ansible --version
    useradd -m ansible
    echo "ansible:111" | chpasswd
    echo "root:root" | chpasswd
    usermod -aG wheel ansible
    echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers.d/ansible
    mkdir -p /home/ansible/.ssh
    chown -R ansible:ansible /home/ansible/.ssh
    chmod 700 /home/ansible/.ssh
    echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config
    sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
    systemctl restart sshd
    echo "${aws_instance.aws_ansible_node1.private_ip} web-designer" >> /etc/hosts
    echo "${aws_instance.aws_ansible_node2.private_ip} dev1" >> /etc/hosts
    echo "${aws_instance.aws_ansible_node3.private_ip} dev2" >> /etc/hosts
    sudo -u ansible ssh-keygen -t ed25519 -f /home/ansible/.ssh/id_ed25519 -N ""
    chmod 600 /home/ansible/.ssh/id_ed25519
    for i in {1..20}; do
      sudo -u ansible sshpass -p "111" ssh-copy-id \
        -o StrictHostKeyChecking=no \
        -i /home/ansible/.ssh/id_ed25519.pub \
        ansible@${aws_instance.aws_ansible_node1.private_ip} && break || sleep 5
    done
    for i in {1..20}; do
      sudo -u ansible sshpass -p "111" ssh-copy-id \
        -o StrictHostKeyChecking=no \
        -i /home/ansible/.ssh/id_ed25519.pub \
        ansible@${aws_instance.aws_ansible_node2.private_ip} && break || sleep 5
    done
    for i in {1..20}; do
      sudo -u ansible sshpass -p "111" ssh-copy-id \
        -o StrictHostKeyChecking=no \
        -i /home/ansible/.ssh/id_ed25519.pub \
        ansible@${aws_instance.aws_ansible_node3.private_ip} && break || sleep 5
    done
    echo "[defaults]" > /home/ansible/ansible.cfg
    echo "inventory = /home/ansible/hosts" >> /home/ansible/ansible.cfg
    echo "remote_user = ansible" >> /home/ansible/ansible.cfg
    echo "host_key_checking = False" >> /home/ansible/ansible.cfg
    echo "interpreter_python = auto_silent" >> /home/ansible/ansible.cfg
    echo "[privilege_escalation]" >> /home/ansible/ansible.cfg
    echo "become = True" >> /home/ansible/ansible.cfg
    echo "become_method = sudo" >> /home/ansible/ansible.cfg
    echo "become_user = root" >> /home/ansible/ansible.cfg
    echo "become_ask_pass = False" >> /home/ansible/ansible.cfg
    echo "[web]" > /home/ansible/hosts
    echo "${aws_instance.aws_ansible_node1.private_ip} ansible_user=root" hostname="web-designer" >> /home/ansible/hosts
    echo "[developers]" >> /home/ansible/hosts
    echo "${aws_instance.aws_ansible_node2.private_ip} ansible_user=ansible" hostname="dev1" >> /home/ansible/hosts
    echo "${aws_instance.aws_ansible_node3.private_ip} ansible_user=ansible" hostname="dev2" >> /home/ansible/hosts
    echo "[web:vars]" >> /home/ansible/hosts
    echo "ansible_password=root" >> /home/ansible/hosts
  EOF
  tags = {
    Name = "controller_node"
  }
}

resource "aws_instance" "aws_ansible_node1" {
  ami                         = "ami-0b536f690ea18620e"
  subnet_id                   = aws_subnet.ansible_subnet.id
  instance_type               = "t3.micro"
  key_name                    = "ansible_key"
  vpc_security_group_ids      = [aws_security_group.ansible_sg.id]
  associate_public_ip_address = true
  user_data                   = <<-EOF
    #!/bin/bash
    yum update -y
    yum install ansible -y
    yum install sshpass -y
    yum install git -y
    ansible --version
    useradd -m ansible
    echo "ansible:111" | chpasswd
    echo "root:root" | chpasswd
    usermod -aG wheel ansible
    echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers.d/ansible
    mkdir -p /home/ansible/.ssh
    chown -R ansible:ansible /home/ansible/.ssh
    chmod 700 /home/ansible/.ssh
    sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
    echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config
    systemctl restart sshd

  EOF
  tags = {
    Name = "ansible_node1"
  }
}

resource "aws_instance" "aws_ansible_node2" {
  ami                         = "ami-0b536f690ea18620e"
  subnet_id                   = aws_subnet.ansible_subnet.id
  instance_type               = "t3.micro"
  key_name                    = "ansible_key"
  vpc_security_group_ids      = [aws_security_group.ansible_sg.id]
  associate_public_ip_address = true
  user_data                   = <<-EOF
    #!/bin/bash
    yum update -y
    yum install ansible -y
    yum install sshpass -y
    yum install git -y
    ansible --version
    useradd -m ansible
    echo "ansible:111" | chpasswd
    echo "root:root" | chpasswd
    usermod -aG wheel ansible
    echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers.d/ansible
    mkdir -p /home/ansible/.ssh
    chown -R ansible:ansible /home/ansible/.ssh
    chmod 700 /home/ansible/.ssh    
    sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
    echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config

    systemctl restart sshd

  EOF
  tags = {
    Name = "ansible_node2"
  }
}
resource "aws_instance" "aws_ansible_node3" {
  ami                         = "ami-0b536f690ea18620e"
  subnet_id                   = aws_subnet.ansible_subnet.id
  instance_type               = "t3.micro"
  key_name                    = "ansible_key"
  vpc_security_group_ids      = [aws_security_group.ansible_sg.id]
  associate_public_ip_address = true
  user_data                   = <<-EOF
    #!/bin/bash
    yum update -y
    yum install ansible -y
    yum install sshpass -y
    yum install git -y
    ansible --version
    useradd -m ansible
    echo "ansible:111" | chpasswd
    echo "root:root" | chpasswd
    usermod -aG wheel ansible
    echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers.d/ansible
    mkdir -p /home/ansible/.ssh
    chown -R ansible:ansible /home/ansible/.ssh
    chmod 700 /home/ansible/.ssh
    sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
    echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config
    systemctl restart sshd

  EOF
  tags = {
    Name = "ansible_node3"
  }
}
