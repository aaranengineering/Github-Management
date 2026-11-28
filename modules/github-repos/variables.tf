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
