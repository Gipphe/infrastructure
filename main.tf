module "dotfiles" {
  source      = "./modules/repository"
  name        = "dotfiles"
  description = "My NixOS configuration"

  required_status_checks = [
    local.status_checks.results,
    local.status_checks.dpulls
  ]
}

module "giphtvim" {
  source      = "./modules/repository"
  name        = "giphtvim"
  description = "My Neovim config"

  required_status_checks = [
    local.status_checks.results,
    local.status_checks.dpulls
  ]
}

module "dotfiles-secrets" {
  source      = "./modules/repository"
  name        = "dotfiles-secrets"
  description = "My secrets"
  visibility  = "private"
}

module "advent-of-code" {
  source      = "./modules/repository"
  name        = "advent-of-code"
  description = "My Advent of Code solutions"
}

module "caseof" {
  source      = "./modules/repository"
  name        = "caseof"
  description = "A case expression-like implementation for javascript"
  has_issues  = true
}

module "ualf" {
  source      = "./modules/repository"
  name        = "ualf"
  description = "A tiny package for parsing LPSS/CGLSS (UALF) strings."
  has_issues  = true
}

module "infrastructure" {
  source      = "./modules/repository"
  name        = "infrastructure"
  description = "My inrastructure"

  required_status_checks = [
    local.status_checks.results,
    local.status_checks.dpulls
  ]
}

module "bevy-test" {
  source      = "./modules/repository"
  name        = "bevy-test"
  description = "Bevy game engine testing"
}

module "flaketilities" {
  source      = "./modules/repository"
  name        = "flaketilities"
  description = "Simple set of utilities I use in some repoes of mine that use Nix"
}

module "oldstats" {
  source      = "./modules/repository"
  name        = "oldstats"
  description = "Fully vibecoded alternative to the now-defunct Mystix app, with the aim of self-hosting"
}

module "comfyui-metadata-statistics" {
  source      = "./modules/repository"
  name        = "comfyui-metadata-statistics"
  description = "Record stats about LORA usage"
}

module "linux-games-info" {
  source      = "./modules/repository"
  name        = "linux-games-info"
  description = "List of games I have for data processing"
  visibility  = "private"
}

module "heidi-60-fake-tickets" {
  source      = "./modules/repository"
  name        = "heidi-60-fake-tickets"
  description = "Mock tickets used for an event"
  visibility  = "private"
}

module "timezone-data-full" {
  source              = "./modules/repository"
  name                = "timezone-data-full"
  description         = "An Elm package containing time zone data from the IANA Time Zone Database"
  default_branch_name = "master"
  enable_rulesets     = false
  fork = {
    source_owner = "justinmimbs"
    source_repo  = "timezone-data"
  }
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
