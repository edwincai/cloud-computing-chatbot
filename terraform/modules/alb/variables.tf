###############################################
# ALB Module Variables
###############################################

variable "project_name" {
  type        = string
  description = "Project name prefix used for tagging and naming ALB resources"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where the ALB will be deployed"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "List of public subnets for ALB placement"
}

variable "alb_sg_id" {
  type        = string
  description = "Security group ID to attach to the ALB"
}

variable "domain_name" {
  type        = string
  description = "Domain name for the chatbot application (e.g., leonow.site)"
}

variable "hosted_zone_id" {
  type        = string
  description = "Route53 Hosted Zone ID for the domain"
}

variable "app_port" {
  type        = number
  description = "Port exposed by the application and used by the ALB target group (e.g., 8080)"
}
