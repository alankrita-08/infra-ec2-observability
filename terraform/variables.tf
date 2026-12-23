variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "Your current public IP with /32"
  type        = string
}

variable "project_name" {
  type    = string
  default = "ec2-observability-lab"
}
