terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {
  owner = "integrations"
  token = var.gh_token
}

variable "gh_token" {
  type        = string
  description = "Token to manipulate GitHub resources"
}

