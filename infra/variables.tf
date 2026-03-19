variable "allowed_ip" {
  description = "Your public IP address (CIDR) that is allowed SSH access"
  type        = string
  # Example: "203.0.113.45/32"
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to your SSH public key file"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "dev"
}
