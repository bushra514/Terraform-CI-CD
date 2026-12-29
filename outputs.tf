output "environment" {
  value = var.environment
}

output "vms_count" {
  value = var.vms_count
}

output "enable_backup" {
  value = var.enable_backup
}

output "vm_names" {
  value = var.vm_names
}

output "tag" {
  value = var.tag
}

output "vm_config" {
  value = var.vm_config
}




########## Expressions #############

output "rg_name" {

  value = local.resource_group_name
}

output "total_disks" {
  value = local.total_disks
}

output "is_large_deployment" {
  value = local.is_large_deployment
}

output "backup_required" {
  value = local.backup_required
}

output "deployment_location" {
  value = local.deployment_location
}


####Functions

output "rgnames"{
    value = local.group_name
}

output "replace_text"{
    value = local.replace_text
}

output "lookup"{
    value = local.lookup
}

output "backup_enabled"{
    value = local.backup_enabled
}

output "select_vm_size"{
    value = local.select_vm_size
}

output "environment_type"{
    value = local.environment_type
}


###for Expressions

output "vm_lists"{
    value = local.dev_vms
}