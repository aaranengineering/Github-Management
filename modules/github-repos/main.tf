data "github_user" "deployer" {
  count    = var.visibility == "public" ? 1 : 0
  username = var.reviewer_username
}

resource "github_repository" "this" {
  name        = var.name
  description = var.description
  visibility  = var.visibility
  auto_init   = false
}

resource "github_repository_environment" "production" {
  count = var.visibility == "public" ? 1 : 0

  repository          = github_repository.this.name
  environment         = "production"
  can_admins_bypass   = false
  prevent_self_review = false

  reviewers {
    users = [data.github_user.deployer[0].id]
  }
}
