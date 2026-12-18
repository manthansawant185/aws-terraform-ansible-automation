output "aws_ansible_controller" {
  description = "Public and private IP addresses of the Ansible controller instance"
  value = {
    public_ip  = aws_instance.aws_ansible_controller.public_ip
    private_ip = aws_instance.aws_ansible_controller.private_ip
  }
}
output "aws_ansible_node1" {
  description = "Public and private IP addresses of the Ansible node1 instance"
  value = {
    public_ip  = aws_instance.aws_ansible_node1.public_ip
    private_ip = aws_instance.aws_ansible_node1.private_ip
  }
}
output "aws_ansible_node2" {
  description = "Public and private IP addresses of the Ansible node2 instance"
  value = {
    public_ip  = aws_instance.aws_ansible_node2.public_ip
    private_ip = aws_instance.aws_ansible_node2.private_ip
  }
}
output "aws_ansible_node3" {
  description = "Public and private IP addresses of the Ansible node3 instance"
  value = {
    public_ip  = aws_instance.aws_ansible_node3.public_ip
    private_ip = aws_instance.aws_ansible_node3.private_ip
  }
}
