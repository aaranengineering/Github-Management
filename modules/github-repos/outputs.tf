output "name" {
  description = "Name of the repository."
  value       = github_repository.this.name
}

output "html_url" {
  description = "HTML URL of the repository."
  value       = github_repository.this.html_url
}

output "visibility" {
  description = "Visibility of the repository."
  value       = github_repository.this.visibility
}
