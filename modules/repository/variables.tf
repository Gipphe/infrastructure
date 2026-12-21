variable "name" {
  type        = string
  description = "Name for the repo"
  nullable    = false
}

variable "description" {
  type        = string
  nullable    = true
  description = "Description of the repo"
}

variable "visibility" {
  type        = string
  default     = "public"
  description = "Whether the repo is private or not"
  nullable    = false
}

variable "fork" {
  type = object({
    source_owner = string
    source_repo  = string
  })
  nullable    = true
  default     = null
  description = "The repo is a fork of another repo"
}

variable "has_issues" {
  type        = bool
  default     = false
  description = "Whether the repo has an issue board"
  nullable    = false
}

variable "archived" {
  type        = bool
  default     = false
  description = "Whether the repo is archived"
  nullable    = false
}

variable "default_branch_name" {
  type        = string
  default     = "main"
  description = "Name of the default branch"
  nullable    = false
}

variable "required_status_checks" {
  type = list(object({
    context        = string
    integration_id = number
  }))
  default     = []
  description = "Required status checks for the default branch"
  nullable    = false
}

variable "additional_rulesets" {
  type = map(object({
    bypass_actors = optional(map(object({
      actor_id    = number
      actor_type  = string
      bypass_mode = string
    })), {})
    conditions = object({
      include = list(string)
      exclude = list(string)
    })

    creation                = optional(bool, false)
    update                  = optional(bool, false)
    deletion                = optional(bool, true)
    required_linear_history = optional(bool, true)
    non_fast_forward        = optional(bool, true)

    pull_request = optional(object({
      allowed_merge_methods             = optional(list(string), ["squash"])
      dismiss_stale_reviews_on_push     = optional(bool, true)
      required_approving_review_count   = optional(number, 0)
      required_review_thread_resolution = optional(bool, true)
    }), {})

    required_status_checks = object({
      do_not_enforce_on_create             = optional(bool, true)
      strict_required_status_checks_policy = optional(bool, true)
      checks = list(object({
        context        = string
        integration_id = number
      }))
    })
  }))
  default  = {}
  nullable = false
}

variable "enable_rulesets" {
  type        = bool
  default     = true
  nullable    = false
  description = "Whether to enable rulesets or not"
}
