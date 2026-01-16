variable "acr_name" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    tags                = map(string)
  }))
}

