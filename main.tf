module "dotfiles" {
  source      = "./modules/repository"
  name        = "dotfiles"
  description = "My NixOS configuration"
  has_issues  = false

  required_status_checks = [
    local.status_checks.results,
    local.status_checks.dpulls
  ]

  additional_rulesets = {
    "Stacked PRs" = {
      bypass_actors = {
        admins = {
          actor_id    = 5
          actor_type  = "RepositoryRole"
          bypass_mode = "always"
        }
        dependabot = {
          actor_id    = 29110
          actor_type  = "Integration"
          bypass_mode = "exempt"
        }
      }
      conditions = {
        include = ["~ALL"]
        exclude = ["refs/heads/main"]
      }

      deletion                = false
      required_linear_history = false
      non_fast_forward        = false
      pull_request            = {}

      required_status_checks = {
        do_not_enforce_on_create             = true
        strict_required_status_checks_policy = true
        checks = [
          local.status_checks.results,
          local.status_checks.dpulls
        ]
      }
    }
  }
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
