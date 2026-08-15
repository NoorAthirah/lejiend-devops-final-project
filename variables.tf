variable "aws_region" {
  description = "AWS region where the EC2 instance will be created."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name prefix for resources."
  type        = string
  default     = "lejien"
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID to use for the EC2 instance."
  type        = string
  default     = "ami-0c02fb55956c7d316"
}

variable "vpc_id" {
  description = "Existing VPC ID to deploy into."
  type        = string
  default     = "vpc-xxxxxxxx"
}

variable "subnet_id" {
  description = "Existing public subnet ID in the target VPC."
  type        = string
  default     = "subnet-xxxxxxxx"
}

variable "security_group_id" {
  description = "Existing public-facing security group ID to attach to the instance."
  type        = string
  default     = "sg-xxxxxxxx"
}

variable "key_name" {
  description = "Existing EC2 key pair name."
  type        = string
  default     = "my-key-pair"
}
