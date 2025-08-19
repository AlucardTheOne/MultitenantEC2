variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-central-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of an existing EC2 key pair for SSH (leave empty to disable SSH key)"
  type        = string
  default     = ""
}

variable "tenant_domains" {
  description = "List of tenant hostnames to serve on this instance"
  type        = list(string)
  default     = ["tenant1.example.com", "tenant2.example.com"]
}

variable "tags" {
  description = "Common tags to apply"
  type        = map(string)
  default = {
    Project = "multitenant-ec2-demo"
  }
}