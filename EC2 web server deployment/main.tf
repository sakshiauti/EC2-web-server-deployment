provider "aws" {
  region = var.aws_region
}

# resource "aws_vpc" "newvpc" {
#   cidr_block = var.vpc_cidr_block
#   tags = {
#     Name = "NewVPC"
#   }
# }

//data sources read-only lookups)
//default VPC lookup to attach our sg correctly
//find latest Amazon Linux 2023 AMI(amazon machine linux machine image)
data "aws_vpc" "default" {
  default = true
}

data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]//amz linux 2023, x86_64 builds
  }
  filter {
    name   = "architecture"
    values = ["x86_64"]    ///CPU [architecture must be only 64bit]
  }
  filter {
    name = "root-device-type"
    values = ["ebs"]     ///only EBS backed AMIs (no instance store)
  }
  filter {
    name = "virtualization-type"
    values = ["hvm"]      ///must support HVM virtualization type
  }
}

//SSH key pair (generate locally, register in aws)
resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096  //key strenght (bits)
  
}

resource "tls_private_key" "generated" {
  algorithm = "RSA"
  rsa_bits  = 4096 //key strenght (bits)
  
}
resource "local_file" "private_key_pem" {
  filename = "generated-key.pem"
  content  = tls_private_key.generated.private_key_pem
  file_permission = "0600" //read/write for owner only
}

resource "aws_key_pair" "new_key_pair" {
  key_name = "${var.project_name}-key"
    public_key = tls_private_key.generated.public_key_openssh //openssh formated public key
}

//sg (allow SSH +HTTP)
resource "aws_security_group" "web_sg" {
  name = "${var.project_name}-sg"
  description = "Allow SSH and HTTP traffic"
  vpc_id = data.aws_vpc.default.id     //attach to default VPC

  ingress {
    description = "Allow SSH from anywhere"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"] //allow SSH from anywhere
  }

  ingress {
    description = "Allow HTTP from anywhere"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"] //allow HTTP from anywhere
}

   egress {
    description = "Allow all outbound traffic"
    from_port = 0
    to_port = 0
    protocol = "-1" //all protocols
    cidr_blocks = ["0.0.0.0/0"] //allow all outbound traffic
    ipv6_cidr_blocks = ["::/0"] //allow all outbound traffic for IPv6 egress
}

    tags = {
        Name = "${var.project_name}-sg"
        project = var.project_name
        ManagedBy = "Terraform"
    }
    }

//EC2 Instance
resource "aws_instance" "web" {
  ami = data.aws_ami.al2023.id
  instance_type = var.instance_type
  key_name = aws_key_pair.new_key_pair.key_name

  //attach to ssh key
    vpc_security_group_ids = [aws_security_group.web_sg.id] //attach to security group
    user_data = file("${path.module}/user_data.sh") //script to install and start Nginx
    tags = {
      Name  = "${var.project_name}-web"
      project = var.project_name
      ManagedBy = "Terraform"
    }
}
