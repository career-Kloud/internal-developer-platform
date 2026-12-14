terraform {
  required_version = ">= 1.9.0"
  required_providers {
    port = {
      source  = "port-labs/port-labs"
      version = "~> 2.30.0"
    }
  }
}

provider "port" {
  # Set PORT_CLIENT_ID and PORT_CLIENT_SECRET in the shell/CI environment.
  # Do not hard-code credentials in this file or commit them.
  base_url = var.port_base_url
}

variable "port_base_url" {
  description = "Port API base URL for your Port data residency region."
  type        = string
  default     = "https://api.port.io"
}

variable "port_action_webhook_url" {
  description = "HTTPS endpoint for the approved Port-to-GitHub Actions dispatch bridge."
  type        = string
}
