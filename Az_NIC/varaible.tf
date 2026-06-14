variable "subnets" {}

variable "nics" {}


# variable "nics" {
#   type = map(object({
#     name                = string
#     location            = string
#     resource_group_name = string
#     subnet_key          = string
#   }))
# }