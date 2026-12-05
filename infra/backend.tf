terraform {
  cloud {
    organization = "aaranengineering"

    workspaces {
      name = "Github-Management"
    }
  }
}
