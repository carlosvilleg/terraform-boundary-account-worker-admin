data "boundary_auth_method" "password" {
  name = "password"
}

resource "boundary_account_password" "worker_admin" {
  name     = var.worker_admin_username
  description = "Worker Administrator, allows workers to register to Boundary"
  auth_method_id = data.boundary_auth_method.password.id
  login_name     = var.worker_admin_username
  password       = var.worker_admin_password
}

resource "boundary_user" "worker_admin" {
  name        = var.worker_admin_username
  description = "Worker Administrator, allows workers to register to Boundary"
  scope_id = "global"
  account_ids = [boundary_account_password.worker_admin.id]
}

resource "boundary_role" "worker_admin" {
  name          = "Worker Admin"
  description = "Worker Administrator, allows workers to register to Boundary"
  scope_id = "global"
  principal_ids = [boundary_user.worker_admin.id]
  grant_strings = ["ids=*;type=*;actions=read,list", "ids=*;type=worker;actions=*"]
}

