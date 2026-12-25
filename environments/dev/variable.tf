variable "pgsql" {} 
variable "admin_password_postgresql" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
}