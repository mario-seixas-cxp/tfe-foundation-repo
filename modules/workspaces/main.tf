resource "tfe_workspace" "this" {
  for_each = var.workspaces
  organization = var.organization
  project_id = var.project_ids[each.value.project]
  name = "${var.prefix}-${each.value.name}"
  terraform_version = var.terraform_version
  auto_apply = each.value.auto_apply
}
resource "tfe_workspace_settings" "this" {
  for_each = var.workspaces
  workspace_id = tfe_workspace.this[each.key].id
  execution_mode = "remote"
}
