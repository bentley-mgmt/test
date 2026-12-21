include "shared" {
  path   = "../defaults.hcl"
  expose = true
}

locals {
  queue_key = { billing = "alpha", dispatch = "beta" }[basename(get_terragrunt_dir())]
  queues    = jsondecode(file("${get_terragrunt_dir()}/../queues/terraform.tfstate")).outputs.queue_urls.value
}

inputs = {
  queue_name = basename(local.queues[local.queue_key])
  backlog    = include.shared.locals.defaults.backlog
}
