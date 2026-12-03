resource "tfe_policy" "this" {
  for_each = var.policies
  organization = var.organization
  name = each.value.name
  kind = each.value.kind
  policy = file("${path.root}/${each.value.file}")
  enforce_mode = each.value.enforce_mode
  query = each.value.query
}
resource "tfe_policy_set" "this" {
  for_each = var.sets
  organization = var.organization
  name = each.value.name
  kind = each.value.kind
  policy_ids = [for p in each.value.policies : tfe_policy.this[p].id]
  project_ids = [for p in each.value.projects : var.project_ids[p]]
  workspace_ids = [for w in each.value.workspaces : var.workspace_ids[w]]
  global = each.value.global
}
