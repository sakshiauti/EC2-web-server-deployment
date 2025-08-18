"Automated deployment of a web server on AWS EC2 using Terraform, Implemnted IaC to provision EC2, security groups, and key pairs, with user_data for automated web server setup. Delivered a fully repeatable, scalable, and browser-accessible environment."


EC2 Web server Deployment
->created VPC,subnet and EC2 instance
->Install Nginx on ec2
->Access it via public ip
->Learn: Networking(VPC,SG(http+ssh access)), terrafrom,ec2 basics

Desciption:
1.Iac:Used Terraform to automates provisioning of AWS resources(EC2, SG, Key pair) instead of manual setup
2.Web server Deployment: Conf the EC2 instance with a user_data script that installs and runs a web server automatically on launch
3.Accessible and Reusable setup: Outputs the publuc DNS and IP for browser access and allow SSh connection, making thh edeployment repeateable and scalable


main.tf
->Terraform conf(resources:VPC,SG,EC2,key pair)

variables.tf
->input var(region,instance type, )

output.tf
->provide EC2 public dns, public ip, key Path

user_data.ssh
->script to install and conf Nginx web

Terraform init
Terraform plan
Terraform apply 

->Copy public dns and ip and open it in browser

Outputs:
public_dns = "ec2-54-80-219-75.compute-1.amazonaws.com"
public_ip = "54.80.219.75"
ssh_private_key_path = "generated-key.pem"# EC2-web-server-deployment
