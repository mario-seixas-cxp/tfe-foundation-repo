resource "tfe_team" "this" {
  for_each = var.teams
  organization = var.organization
  name = each.value.name
  organization_access {
    manage_projects = each.value.manage_projects
    manage_workspaces = each.value.manage_workspaces
    manage_policies = each.value.manage_policies
    manage_vcs_settings = each.value.manage_vcs_settings
    manage_modules = each.value.manage_modules
  }
}
resource "tfe_team_members" "this" {
  for_each = var.teams
  team_id = tfe_team.this[each.key].id
  usernames = each.value.usernames
}
