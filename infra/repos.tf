locals {
  repos = {
    ".github" = {
      description  = "Org Wide defaults for Github repositories"
      visibility   = "public"
    }
    "Github-Management" = {
      description  = "Managing Github Organisation "
      visibility   = "public"
    }
  }
}

module "github_repos" {
  for_each          = local.repos
  source            = "../modules/github-repos"
  name              = each.key
  description       = each.value.description
  visibility        = each.value.visibility
  reviewer_username = var.github_environment_reviewer
}
