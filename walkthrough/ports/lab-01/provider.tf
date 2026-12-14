terraform {
  required_version = ">= 1.13.0"
  required_providers {
    port-labs = {
      source  = "port-labs/port-labs"
      version = "2.43.0"
    }
    port-labs = {
      source  = "port-labs/port-labs"
      version = "2.43.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "port-labs" {
  # Configuration options
  base_url = var.port_base_url
}

variable "port_base_url" {
  description = "Port API base URL for your Port data residency region."
  type        = string
  default     = "https://api.port.io"
}

