resource "random_pet" "name" {
  length    = 2
  separator = "-"
}

resource "random_integer" "port" {
  min = 1024
  max = 9999
}

output "service_name" {
  value = random_pet.name.id
}

output "service_port" {
  value = random_integer.port.result
}
