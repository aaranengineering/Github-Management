variable "name" {
  description = "Name of the repository to create."
  type        = string
}

variable "description" {
  description = "Description of the repository."
  type        = string
  default     = ""
}

variable "visibility" {
  description = "Repository visibility."
  type        = string
}

variable "reviewer_username" {
  description = "GitHub username that must approve production deployments."
  type        = string
}

variable "has_issues" {
  description = "Whether GitHub Issues are enabled for the repository."
  type        = bool
  default     = true
}

variable "has_projects" {
  description = "Whether GitHub Projects are enabled for the repository."
  type        = bool
  default     = true
}

variable "has_wiki" {
  description = "Whether the GitHub Wiki is enabled for the repository."
  type        = bool
  default     = true
}
