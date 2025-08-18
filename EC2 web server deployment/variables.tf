variable "aws_region" {
    type = string
  description = "Value for AWS region"
  default = "us-east-1"
}

# variable "vpc_cidr_block" {
#     description = "value for cidr block for new VPC"
#     default = "10.0.0.0/16"
# }

variable "project_name" {
    type = string
    description = "value for project name fro tagging and key names"
    default = "ec2-web-project"
}

variable "instance_type" {
    type = string
    description = " for EC2 instance type"
    default = "t3.micro"
  
}