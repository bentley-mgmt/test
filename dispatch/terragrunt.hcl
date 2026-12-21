include "shared" {
  path   = "${get_terragrunt_dir()}/../defaults.hcl"
  expose = true
}

dependency "network" {
  config_path = "../network"
}

locals {
  override = jsondecode(file("${get_terragrunt_dir()}/override.json"))
}

inputs = {
  backlog            = include.shared.locals.defaults.backlog
  latency            = local.override.latency
  private_subnet_ids = [for subnet in dependency.network.outputs.network.private_subnets : subnet.id]
}
