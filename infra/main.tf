resource "aws_instance" "ec2-jenkins" {
  #count                 = var.instance_count
  for_each               = toset(var.instance_name)
  ami                    = local.ami[each.value]
  instance_type          = local.instance_type
  vpc_security_group_ids = [aws_security_group.allow_tls[each.value].id]
  key_name               = local.key_name
  tags                   = merge(local.common_tags, { Name = "${each.value}" })
  root_block_device {
    volume_size           = 50    # The size of the volume in GiB
    volume_type           = "gp2" # The volume type (e.g., gp2, gp3, io1, etc.)
    delete_on_termination = true  # Whether the volume should be deleted on instance termination
    # encrypted           = true  # Enable volume encryption
  }
}


resource "aws_key_pair" "ssh_key" {
  key_name   = "ec2-jenkins"
  public_key = file(local.ssh_pub_key)
}


resource "aws_security_group" "allow_tls" {
  for_each    = toset(var.instance_name)
  name        = "${each.value}-firewall"
  description = "allowed inbound and outbound rules"

  dynamic "ingress" { # dynamic block used on inbound rules
    for_each = local.inbound_ports
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  egress {
    from_port   = var.outbound_ports
    to_port     = var.outbound_ports
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${each.value}-firewall-allowed"
  }
}
