variable "web_instance_type" {
  description = "The instance type for the web servers"
  type        = string
  default     = "t3.micro"
}

variable "app_instance_type" {
  description = "The instance type for the app servers"
  type        = string
  default     = "t3.micro"
}
