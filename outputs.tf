output "resource_group_name" {
  description = "Nombre del Resource Group creado"
  value       = azurerm_resource_group.rg.name
}

output "virtual_network_name" {
  description = "Nombre de la Virtual Network creada"
  value       = azurerm_virtual_network.vnet.name
}

output "vm_names" {
  description = "Lista de nombres de las maquinas virtuales"
  value       = keys(azurerm_windows_virtual_machine.vm)
}

output "private_ip_addresses" {
  description = "Direcciones IP privadas de todas las maquinas virtuales"
  value = {
    for vm_name, nic in azurerm_network_interface.nic :
    vm_name => nic.ip_configuration[0].private_ip_address
  }
}

output "jump_public_ip" {
  description = "Direccion IP publica de VM-JUMP"
  value       = azurerm_public_ip.jump_public_ip.ip_address
}

output "rdp_command_jump" {
  description = "Comando orientativo para conectarse por RDP a VM-JUMP"
  value       = "mstsc /v:${azurerm_public_ip.jump_public_ip.ip_address}"
}