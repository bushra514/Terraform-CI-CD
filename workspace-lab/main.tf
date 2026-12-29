terraform {
  required_version = ">= 1.0"
}


resource "terraform_data" "env"{
    input = "server4"

    lifecycle{
        #prevent_destroy = true
        /*    
        ignore_changes = [
            input
        ]*/

        create_before_destroy = true
    }
}