resource "tfe_variable_set" "this" {
  for_each = var.sets
  organization = var.organization
  name = each.value.name
  global = each.value.global
}
locals {
  project_links = {for x in flatten([for k,s in var.sets : [for p in s.projects : {set=k, target=p}]]) : "${x.set}/${x.target}" => x}
  workspace_links = {for x in flatten([for k,s in var.sets : [for w in s.workspaces : {set=k, target=w}]]) : "${x.set}/${x.target}" => x}
}
resource "tfe_project_variable_set" "this" {
  for_each = local.project_links
  variable_set_id = tfe_variable_set.this[each.value.set].id
  project_id = var.project_ids[each.value.target]
}
resource "tfe_workspace_variable_set" "this" {
  for_each = local.workspace_links
  variable_set_id = tfe_variable_set.this[each.value.set].id
  workspace_id = var.workspace_ids[each.value.target]
}
resource "tfe_variable" "plain" {
  for_each = var.variables
  variable_set_id = tfe_variable_set.this[each.value.set].id
  key = each.value.key
  value = each.value.value
  category = each.value.category
}
resource "tfe_variable" "secret" {
  for_each = var.secret_definitions
  variable_set_id = tfe_variable_set.this[each.value.set].id
  key = each.value.key
  value = var.secret_values[each.key]
  category = each.value.category
  sensitive = true
}
