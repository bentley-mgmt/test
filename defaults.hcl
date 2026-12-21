locals {
  defaults = jsondecode(file("${get_terragrunt_dir()}/../defaults.json"))
}
