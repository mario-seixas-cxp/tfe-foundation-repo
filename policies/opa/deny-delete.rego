package terraform
import rego.v1
deny contains msg if {
  some rc in input.plan.resource_changes
  "delete" in rc.change.actions
  msg := sprintf("Delete blocked: %s", [rc.address])
}
