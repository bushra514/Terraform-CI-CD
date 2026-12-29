environment   = "Dev"
vms_count     = 3
enable_backup = true
vm_names      = ["VM1", "VM2"]
tag = {
  environment = "development"
  owner       = "mona"
  project     = "terraform"
}
vm_config = {
  name = "vm01"
  size = "standard-B2s"
}

############Expressions##########

environments = "dev"

vm_count1 = 3

enable_backups = true

locations = "Us"

vm_size = "Standard_B2s"



#### modules + for_each

resource_groups = {
    rg_dev = {
        location = "Central India"
        environment = "development"
    }

    rg_testing = {
        location = "Central Us"
        environment = "Testing"
    }

    rg_prod = {
        location = "Central India"
        environment = "Production"
    }
}



##########3 Dynamic blocks

security_rules = {

    http =  {
        priority = 100
        port = 80
        source_address = "*"
    }

    https =  {
        priority = 110
        port = 80
        source_address = "*"
    }

    SSH =  {
        priority = 150
        port = 22
        source_address = "10.0.0.0/23"
    }
}
