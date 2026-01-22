variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-south-2"
}
 
variable "ems_project" {
  description = "testglobal"
  type        = string
  default     = "testglobal"
}
 
variable "vpc_cidr" {
  default = "10.0.0.0/16"
}
 
variable "public_subnets" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}
 
variable "private_subnets" {
  type    = list(string)
  default = ["10.0.11.0/24", "10.0.12.0/24"]
}
variable "db_password" {
  description = "MySQL DB password"
  type        = string
  sensitive   = true
}