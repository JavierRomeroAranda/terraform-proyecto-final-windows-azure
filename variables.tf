variable "resource_group_name" {
  description = "Nombre del Resource Group"
  type        = string
}

variable "location" {
  description = "Region de Azure"
  type        = string
}

variable "environment" {
  description = "Entorno del proyecto"
  type        = string
}

variable "owner" {
  description = "Propietario del proyecto"
  type        = string
}

variable "course" {
  description = "Curso asociado al proyecto"
  type        = string
}

variable "vnet_name" {
  description = "Nombre de la Virtual Network"
  type        = string
}

variable "vnet_address_space" {
  description = "Espacio de direcciones de la VNET"
  type        = list(string)
}

variable "subnet_name" {
  description = "Nombre de la subnet"
  type        = string
}

variable "subnet_prefix" {
  description = "Espacio de direcciones de la subnet"
  type        = list(string)
}

variable "vm_names" {
  description = "Mapa de maquinas virtuales Windows"
  type = map(object({
    private_ip = string
    public_ip  = bool
  }))
}

variable "vm_size" {
  description = "Tamaño de las maquinas virtuales"
  type        = string
}

variable "admin_username" {
  description = "Usuario administrador de las maquinas virtuales"
  type        = string
}

variable "admin_password" {
  description = "Password administrador de las maquinas virtuales"
  type        = string
  sensitive   = true
}

variable "allowed_rdp_source_ip" {
  description = "IP publica permitida para conectarse por RDP a VM-JUMP"
  type        = string
}