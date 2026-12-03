resource "tfe_team_project_access" "this" {
  for_each = var.project_access
  team_id = var.team_ids[each.value.team]
  project_id = var.project_ids[each.value.project]
  access = each.value.access
}
resource "tfe_team_access" "this" {
  for_each = var.workspace_access
  team_id = var.team_ids[each.value.team]
  workspace_id = var.workspace_ids[each.value.workspace]
  access = each.value.permissions == null ? each.value.access : null
  dynamic "permissions" {
    for_each = each.value.permissions == null ? [] : [each.value.permissions]
    content {
      runs = permissions.value.runs
      variables = permissions.value.variables
      state_versions = permissions.value.state_versions
      sentinel_mocks = permissions.value.sentinel_mocks
      workspace_locking = permissions.value.workspace_locking
      run_tasks = permissions.value.run_tasks
      policy_overrides = permissions.value.policy_overrides
    }
  }
}
