terraform {
  required_version = "= 1.13.12"
  required_providers {
    aws = {
      source  = "registry.opentofu.org/hashicorp/aws"
      version = "= 6.25.0"
    }
  }
}

variable "account" {
  type = string
}

variable "prefix" {
  type = string
}

provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = [var.account]
}

resource "aws_sqs_queue" "queue" {
  for_each                   = { alpha = "alpha", beta = "beta" }
  name                       = "${var.prefix}-${each.key}"
  visibility_timeout_seconds = each.key == "alpha" ? 30 : 31
}

resource "aws_sqs_queue" "monitor" {
  name                       = "${var.prefix}-monitor"
  visibility_timeout_seconds = 33
}

output "queue_urls" {
  value = { for key, queue in aws_sqs_queue.queue : key => queue.url }
}
