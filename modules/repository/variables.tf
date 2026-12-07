variable "name" {
  type        = string
  description = "Name for the repo"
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
}

variable "has_issues" {
  type        = bool
  default     = true
  description = "Whether the repo has an issue board"
}

variable "archived" {
  type        = bool
  default     = false
  description = "Whether the repo is archived"
}

variable "default_branch_name" {
  type        = string
  default     = "main"
  description = "Name of the default branch"
}

variable "required_status_checks" {
  type = list(object({
    context        = string
    integration_id = number
  }))
}
