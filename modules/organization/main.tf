resource "tfe_organization" "this" {
  name = var.name
  email = var.email
  lifecycle { prevent_destroy = true }
}
