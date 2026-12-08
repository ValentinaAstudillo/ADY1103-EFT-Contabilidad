
variable "region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "admin_cidr" {
  description = "Public IP allowed to access SSH and Grafana"
  type        = string
}

variable "project" {
  description = "Project identifier"
  type        = string
  default     = "ADY1103-EFT"
}
