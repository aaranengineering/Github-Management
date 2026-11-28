data "github_user" "workflow_reviewer" {
  username = var.github_environment_reviewer
}

resource "github_repository_environment" "terraform_deploy" {
  repository          = "Github-Management"
  environment         = "production"
  can_admins_bypass   = false
  prevent_self_review = false

  reviewers {
    users = [data.github_user.workflow_reviewer.id]
  }
}
