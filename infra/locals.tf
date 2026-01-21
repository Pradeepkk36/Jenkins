locals {
  #ami           = var.instance_name == "master-node" ? data.aws_ami.master_ami.id : var.instance_name == "agent-node" ? data.aws_ami.agent_ami.id : data.aws_ami.master_ami.id
  ami = {
    master-node = data.aws_ami.master_ami.id
    agent-node  = data.aws_ami.agent_ami.id
  }
  ssh_pub_key   = "C:/Users/User/devops/ssh-key/aws_ssh_key.pub"
  key_name      = aws_key_pair.ssh_key.key_name
  instance_type = var.environment == "prod" ? "t3.small" : "t3.micro"
  inbound_ports = [22, 80] # used for dynamic blocks parameter
  common_tags = {
    #Name      = "${var.instance_name}-node"
    Purpose   = "Terraform-Practices"
    component = "Sample-Instance"
  }
}