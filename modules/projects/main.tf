resource "tfe_project" "this" {
  for_each = var.projects
  organization = var.organization
  name = each.value
}
