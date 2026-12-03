resource "tfe_registry_module" "this" {
  for_each = var.modules
  organization = var.organization
  name = each.value.name
  module_provider = each.value.provider
  registry_name = "private"
}
