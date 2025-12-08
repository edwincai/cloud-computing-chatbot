###############################################
# Root Variables
###############################################

# ------------ Project ------------
variable "project_name" {
  type    = string
  default = "chatbotleo"
}

variable "vpc_cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "public_subnet2_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.0.3.0/24"
}

variable "private_subnet2_cidr" {
  type    = string
  default = "10.0.4.0/24"
}

variable "availability_zone_1" {
  type    = string
  default = "us-east-1a"
}

variable "availability_zone_2" {
  type    = string
  default = "us-east-1b"
}

# ------------ Application ------------
variable "app_port" {
  description = "Port the chatbot app listens on"
  type        = number
  default     = 8080
}

# ------------ Autoscaling / EC2 ------------
variable "instance_type" {
  description = "Instance type for chatbot EC2 instances"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of the existing EC2 key pair to use"
  type        = string
  default     = "chatbotleo-key"
}


variable "desired_capacity" {
  type    = number
  default = 1
}

variable "min_size" {
  type    = number
  default = 1
}

variable "max_size" {
  type    = number
  default = 2
}

variable "github_repo_url" {
  description = "GitHub repo URL for the chatbot (your fork)"
  type        = string
  default     = "https://github.com/leonrdo222/cloud-computing-chatbot-docker.git"
}

# ------------ Domain / Route53 / ACM ------------
variable "domain_name" {
  description = "Root domain for the chatbot"
  type        = string
  default     = "leonow.site"
}

variable "hosted_zone_id" {
  description = "Route53 hosted zone ID for the domain"
  type        = string
}

# ------------ AWS Region ------------
variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}
