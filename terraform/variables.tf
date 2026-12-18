variable "aws_region" {
  description = "AWS region for all resources"
  type        = string
  default     = "ap-south-1" # Mumbai region
}

variable "app_name" {
  description = "Application name prefix"
  type        = string
  default     = "ecs-fargate-cicd-app"
}

variable "container_port" {
  description = "Port exposed by the Node.js container"
  type        = number
  default     = 3000
}