variable "service" { type = string }
variable "scope" { type = string }
variable "backlog" { type = number }
variable "latency" { type = number }

locals {
  thresholds = {
    backlog = var.backlog
    latency = var.latency
  }
}

module "threshold" {
  source    = "./threshold"
  for_each  = local.thresholds
  service   = var.service
  scope     = var.scope
  metric    = each.key
  threshold = each.value
}
