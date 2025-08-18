output "public_ip" {
  description = "value for public IP of the EC2 instance"
  value = aws_instance.web.public_ip
}

output "public_dns" {
  description = "value for public DNS of EC2 instance"
  value = aws_instance.web.public_dns
}

output "ssh_private_key_path" {
    description = "value for the path to the SSH private key file(pem file)"
    value = local_file.private_key_pem.filename
}