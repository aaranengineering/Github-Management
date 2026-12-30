locals {
  repos = {
    ".github" = {
      description = "Org Wide defaults for Github repositories"
      visibility  = "public"
    }
    "Github-Management" = {
      description = "Managing Github Organisation "
      visibility  = "public"
    }
    "Python-Template" = {
      description = "Template repositories for Python solutions"
      visibility  = "public"
      is_template = true
    }
    "Azure-Infrastructure" = {
      description = "Azure Infrastructure as Code"
      visibility  = "public"
    }
    "Quant-Desk" = {
      description = "Paper-only strategy research and deterministic offline replay"
      visibility  = "public"
    }
    "UsefulEdge-Management" = {
      description = "UsefulEdge Management Code"
      visibility  = "private"
    }
  }
}




########## Do not touch below this line ########## 
module "github_repos" {
  for_each          = local.repos
  source            = "../modules/github-repos"
  name              = each.key
  description       = each.value.description
  visibility        = each.value.visibility
  is_template       = try(each.value.is_template, false)
  template          = try(each.value.template, null)
  reviewer_username = var.github_environment_reviewer
}
