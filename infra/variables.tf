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
