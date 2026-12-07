module "dotfiles" {
  source      = "./modules/repository"
  name        = "dotfiles"
  description = "My NixOS configuration"
  has_issues  = false

  required_status_checks = [
    local.status_checks.results,
    local.status_checks.dpulls
  ]
}

module "giphtvim" {
  source      = "./modules/repository"
  name        = "giphtvim"
  description = "My Neovim config"
  has_issues  = false

  required_status_checks = [
    local.status_checks.results,
    local.status_checks.dpulls
  ]
}

locals {
  integration_ids = {
    github_actions = 15368
    dpulls         = 48063
  }

  status_checks = {
    results = {
      context        = "Results"
      integration_id = local.integration_ids.github_actions
    }
    dpulls = {
      context        = "dpulls"
      integration_id = local.integration_ids.dpulls
    }
  }
}
