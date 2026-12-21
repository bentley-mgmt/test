variable "backlog" { type = number }
variable "latency" { type = number }
variable "zone_id" { type = string }

module "alarms" {
  source  = "../modules/alarms"
  service = "billing"
  scope   = var.zone_id
  backlog = var.backlog
  latency = var.latency
}
