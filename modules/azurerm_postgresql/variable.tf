variable "pgsql" {
  description = "PostgreSQL Flexible Server configuration"
  type        = any
}

variable "admin_password_postgresql" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
}