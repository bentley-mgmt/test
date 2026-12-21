resource "terraform_data" "network" {
  input = {
    private_subnets = [
      { id = "subnet-east", zone = "a" },
      { id = "subnet-west", zone = "b" },
    ]
    route_table_id = "rtb-primary"
  }
}

output "network" {
  value = terraform_data.network.output
}
