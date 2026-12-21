inputs = {
  alpha = jsondecode(file("${get_terragrunt_dir()}/alpha.json")).visibility
  beta  = jsondecode(file("${get_terragrunt_dir()}/beta.json")).visibility
}
