data "github_user" "deployer" {
  count    = var.visibility == "public" ? 1 : 0
  username = var.reviewer_username
}

resource "github_repository" "this" {
  #checkov:skip=CKV_GIT_3: Vulnerability alerts are enabled by the dedicated resource below.
  name         = var.name
  description  = var.description
  visibility   = var.visibility
  auto_init    = false
  has_issues   = var.has_issues
  has_projects = var.has_projects
  has_wiki     = var.has_wiki
  is_template  = var.is_template

  dynamic "template" {
    for_each = var.template == null ? [] : [var.template]

    content {
      owner                = "aaranengineering"
      repository           = template.value.repository
      include_all_branches = template.value.include_all_branches
    }
  }
}

resource "github_repository_vulnerability_alerts" "this" {
  repository = github_repository.this.name
  enabled    = true
}

moved {
  from = github_repository_ruleset.default_branch
  to   = github_repository_ruleset.default_branch[0]
}

resource "github_repository_ruleset" "default_branch" {
  count = var.visibility == "public" ? 1 : 0

  name        = "Protect default branch"
  repository  = github_repository.this.name
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }

  rules {
    deletion         = true
    non_fast_forward = true
  }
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
