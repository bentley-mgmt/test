variable "backlog" { type = number }
variable "latency" { type = number }
variable "private_subnet_ids" { type = list(string) }

module "alarms" {
  source  = "../modules/alarms"
  service = "dispatch"
  scope   = join(",", var.private_subnet_ids)
  backlog = var.backlog
  latency = var.latency
}
