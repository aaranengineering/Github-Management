terraform {
  backend "http" {
    address        = "https://gitlab.com/api/v4/projects/89601103/terraform/state/github-management"
    lock_address   = "https://gitlab.com/api/v4/projects/89601103/terraform/state/github-management/lock"
    unlock_address = "https://gitlab.com/api/v4/projects/89601103/terraform/state/github-management/lock"
    lock_method    = "POST"
    unlock_method  = "DELETE"
    username       = "aaranbhambra-jpg"
    retry_wait_min = 5
  }
}
