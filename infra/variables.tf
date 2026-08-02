variable "aws_region" {
  description = "AWS Region"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR Block"
  type        = string
}

variable "public_subnet_1" {
  description = "Public Subnet 1 CIDR"
  type        = string
}

variable "public_subnet_2" {
  description = "Public Subnet 2 CIDR"
  type        = string
}

variable "private_subnet_1" {
  description = "Private Subnet 1 CIDR"
  type        = string
}

variable "private_subnet_2" {
  description = "Private Subnet 2 CIDR"
  type        = string
}
variable "bucket_name" {
  description = "S3 Bucket Name"
  type        = string
}


variable "container_name" {
  default = "ai-app"
}
variable "account_id" {
  type = string
}
variable "db_name" {
  type = string
}

variable "db_user" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}