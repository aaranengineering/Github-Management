variable "github_owner" {
  description = "GitHub user or organization that owns the managed repositories."
  type        = string
  default     = "aaranengineering"
}

variable "github_environment_reviewer" {
  description = "GitHub username that must approve production deployments."
  type        = string
  default     = "aaranbhambra-jpg"
}

variable "github_token" {
  description = "Token used by the GitHub provider."
  type        = string
  sensitive   = true
}

variable "repositories" {
  description = "Repositories to create, keyed by a stable local identifier."
  type = map(object({
    name        = string
    description = optional(string, "")
    visibility  = string
  }))
  default = {}
}