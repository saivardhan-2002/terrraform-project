variable "aws_region" {
  default = "us-east-1"
}

variable "cidr_block" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr_1" {
  default = "10.0.1.0/24"
}

variable "public_subnet_cidr_2" {
  default = "10.0.2.0/24"
}

variable "private_subnet_cidr_1" {
  default = "10.0.11.0/24"
}

variable "private_subnet_cidr_2" {
  default = "10.0.12.0/24"
}

variable "database_subnet_cidr_1" {
  default = "10.0.21.0/24"
}

variable "database_subnet_cidr_2" {
  default = "10.0.22.0/24"
}