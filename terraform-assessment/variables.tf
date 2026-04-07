variable "region" {
  description = "The AWS region to deploy in"
  type        = string
  default     = "us-east-1"
}

variable "my_ip" {
  description = "Your local public IP address in CIDR format (e.g., 1.2.3.4/32)"
  type        = string
}

variable "key_name" {
  description = "The name of your pre-existing AWS SSH Key Pair"
  type        = string
}

variable "instance_type_web" {
  description = "Instance type for Web Servers"
  type        = string
  default     = "t4g.small" # t4g is the ARM equivalent of t3
}

variable "instance_type_db" {
  description = "Instance type for Database Server"
  type        = string
  default     = "t4g.small"
}
