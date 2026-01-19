variable "aws_region" {
  default = "us-east-1"
}

variable "ami_id" {
  description = "Amazon Linux 2 AMI"
}

variable "my_ip" {
  description = "Your public IP with /32"
}
