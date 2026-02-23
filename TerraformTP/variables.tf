variable "resource_group_name" {
  type    = string
  default = "tpazure-rg"
}

variable "location" {
  type    = string
  default = "switzerlandnorth"
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}

variable "tags" {
  type = map(string)
  default = {
    environment = "Terraform"
    project     = "Terraform"
    owner       = "Nathan NOELIJAONA"
  }
}