terraform {
  required_version = "= 1.13.12"
  required_providers {
    aws = {
      source  = "registry.opentofu.org/hashicorp/aws"
      version = "= 6.25.0"
    }
  }
}

provider "aws" {
  region      = "us-east-1"
  max_retries = 0
}

variable "queue_name" { type = string }
variable "backlog" { type = number }

module "alarms" {
  source     = "../modules/alarms"
  queue_name = var.queue_name
  backlog    = var.backlog
}
