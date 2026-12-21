variable "service" { type = string }
variable "scope" { type = string }
variable "metric" { type = string }
variable "threshold" { type = number }

resource "terraform_data" "alarm" {
  input = {
    service   = var.service
    scope     = var.scope
    metric    = var.metric
    threshold = var.threshold
  }
}
