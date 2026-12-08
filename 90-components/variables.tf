variable "project" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "components" {
  default = {
    catalogue = {
      app_version   = "v3"
      rule_priority = 100
    }

    user = {
      app_version   = "v3"
      rule_priority = 110
    }

    cart = {
      app_version   = "v3"
      rule_priority = 120
    }
  }
}