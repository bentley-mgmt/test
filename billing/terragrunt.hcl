include "shared" {
  path   = "${get_terragrunt_dir()}/../defaults.hcl"
  expose = true
}

locals {
  override = jsondecode(file("${get_terragrunt_dir()}/override.json"))
  zones    = jsondecode(file("${get_terragrunt_dir()}/../zones.json"))
}

inputs = {
  backlog = include.shared.locals.defaults.backlog
  latency = local.override.latency
  zone_id = local.zones.zone_id
}
