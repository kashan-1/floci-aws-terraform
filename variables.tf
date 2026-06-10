variable "rsa_bits" {
  description = "Size of RSA key"
  type        = number
  default     = 4096
}

variable "key_name" {
  description = "Name of AWS key pair and pem file"
  type        = string
  default     = "dev-key"
}

variable "sg_name" {
  description = "Security group name"
  type        = string
  default     = "allow_ssh"
}

variable "ssh_cidr_blocks" {
  description = "Allowed SSH CIDR blocks"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ami_id" {
  description = "AMI ID for EC2"
  type        = string
  default     = "ami-0abc12345678"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "user_data_file" {
  description = "Path to user data script"
  type        = string
  default     = "user_data.sh"
}

variable "instance_name" {
  description = "Tag name for EC2 instance"
  type        = string
  default     = "floci-dev-instance"
}