resource "github_repository" "this" {
  name            = var.name
  description     = var.description
  visibility      = var.visibility
  has_issues      = var.has_issues
  has_discussions = false
  has_projects    = false
  has_wiki        = false

  allow_merge_commit  = false
  allow_squash_merge  = true
  allow_rebase_merge  = false
  allow_auto_merge    = true
  allow_update_branch = true

  squash_merge_commit_title   = "PR_TITLE"
  squash_merge_commit_message = "PR_BODY"

  delete_branch_on_merge = true
  auto_init              = false
  archived               = var.archived
  archive_on_destroy     = true
}

resource "github_repository_dependabot_security_updates" "this" {
  repository = github_repository.this.name
  enabled    = true
}

resource "github_branch" "main" {
  repository = github_repository.this.name
  branch     = var.default_branch_name
}

resource "github_branch_default" "this" {
  repository = github_repository.this.name
  branch     = github_branch.main.branch
}

resource "github_repository_ruleset" "default_branch_protection" {
  name        = "Default branch protection"
  repository  = github_repository.this.name
  target      = "branch"
  enforcement = "active"

  bypass_actors {
    actor_id    = 5
    actor_type  = "RepositoryRole"
    bypass_mode = "pull_request"
  }

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }

  rules {
    creation         = false
    deletion         = true
    update           = false
    non_fast_forward = true

    required_linear_history = true

    dynamic "required_status_checks" {
      for_each = length(var.required_status_checks) > 0 ? [0] : []
      content {
        dynamic "required_check" {
          for_each = toset(var.required_status_checks)
          content {
            context        = required_check.key.context
            integration_id = required_check.key.integration_id
          }
        }
      }
    }

    pull_request {
      allowed_merge_methods             = ["squash"]
      dismiss_stale_reviews_on_push     = true
      required_approving_review_count   = 0
      required_review_thread_resolution = true
    }
  }
}

resource "github_repository_ruleset" "additional_rulesets" {
  for_each = var.additional_rulesets

  name        = each.key
  repository  = github_repository.this.name
  target      = "branch"
  enforcement = "active"

  dynamic "bypass_actors" {
    for_each = each.value.bypass_actors
    content {
      actor_id    = bypass_actors.value.actor_id
      actor_type  = bypass_actors.value.actor_type
      bypass_mode = bypass_actors.value.bypass_mode
    }
  }

  conditions {
    ref_name {
      include = each.value.conditions.include
      exclude = each.value.conditions.exclude
    }
  }

  rules {
    creation         = each.value.creation
    deletion         = each.value.deletion
    update           = each.value.update
    non_fast_forward = each.value.non_fast_forward

    required_linear_history = each.value.required_linear_history

    dynamic "required_status_checks" {
      for_each = length(each.value.required_status_checks.checks) > 0 ? [0] : []
      content {
        do_not_enforce_on_create             = each.value.required_status_checks.do_not_enforce_on_create
        strict_required_status_checks_policy = each.value.required_status_checks.strict_required_status_checks_policy
        dynamic "required_check" {
          for_each = toset(each.value.required_status_checks.checks)
          content {
            context        = required_check.key.context
            integration_id = required_check.key.integration_id
          }
        }
      }
    }

    pull_request {
      allowed_merge_methods             = each.value.pull_request.allowed_merge_methods
      dismiss_stale_reviews_on_push     = each.value.pull_request.dismiss_stale_reviews_on_push
      required_approving_review_count   = each.value.pull_request.required_approving_review_count
      required_review_thread_resolution = each.value.pull_request.required_review_thread_resolution
    }
  }
}
