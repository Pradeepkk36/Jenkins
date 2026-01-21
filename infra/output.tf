output "aws_pub_ip_map" {
  description = "Map of instance names to their public IPs"
  value       = { for name, instance in aws_instance.ec2-jenkins : name => instance.public_ip }
}

output "aws_pub_dns_map" {
  description = "Map of instance names to their public DNS names"
  value       = { for name, instance in aws_instance.ec2-jenkins : name => instance.public_dns }
}
