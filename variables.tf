#Defining variables instead of hardcoding values

/*variable "resource_group_name" {
    type: string
}*/

variable "resource_group_name" {
  description = "Name of the resource group"
  default     = "terr-lab"
}

variable "location" {
  description = "location"
  default     = "Central India"
}


variable "environment" {
  type = string
}

variable "vms_count" {
  type = number
}

variable "enable_backup" {
  type = bool
}

variable "vm_names" {
  type = list(string)
}

variable "tag" {
  type = map(string)
}

variable "vm_config" {
  type = object({
    name = string
    size = string
  })
}


#####################################

variable "environment1" {
  type    = string
  default = "dev"
}

############Expressions##########

variable "environments" {
  type = string
}

variable "vm_count1" {
  type = number
}

variable "enable_backups" {
  type = bool
}

variable "locations" {
  type = string
}

variable "vm_size" {
  type = string
}


##### For Expressions

variable "vm_lists"{
    type = list(string)
    default = [
        "vm01",
        "vm02",
        "vm03"
    ]
}

############3 modules + for_each
# decalre variable for root module for_each as first root_module will map the variables then pass it to child module one by one 

variable "resource_groups"{
    type = map(object({
        location = string
        environment = string
    }))
}



########### Dynamic blocks
# Dynamic blocks are used when we want to generate multiple nested blocks inside a single resource.

variable "security_rules"{
    type = map(object({
        priority = number
        port = number
        source_address = string
    }))
}