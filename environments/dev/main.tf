module "postgresql" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-postgresql-flexible-server.git"
  pgsql = var.pgsql
}