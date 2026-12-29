variable "vnet_resource_group" {
  description = "Virtual network resource_group"
  type        = string
}

variable "vnet_location" {
  description = "Virtual network location"
  type        = string
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
}


variable "address_space" {
  description = "Virtual network address address_space"
  type        = list(string)
}

variable "subnets" {
  description = "Virtual network subnets"
  type = map(object({
    address_prefixes = list(string)
  }))

  default = {}
}