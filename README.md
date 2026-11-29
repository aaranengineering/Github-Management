# GitHub Management

This repository manages GitHub resources with Terraform.

## Managed repositories

The configuration manages the organization's public `.github`, `Github-Management`, and
`Python-Template` repositories. Add more repositories to the `repos` map in `infra/repos.tf`.
Each map key is the repository name, and each value supplies a description and `public` or
`private` visibility. Issues, Projects, and Wiki default to enabled; set an individual flag to
`false` to disable it:

```hcl
repos = {
  example = {
    description = "Example repository"
    visibility  = "private"
    has_wiki    = false
  }
}
```

Repositories are not templates by default. Set `is_template = true` to make a repository usable as
a template. To create a repository from a template, provide its name. The owner is fixed to
`aaranengineering` in the module:

```hcl
locals {
  repos = {
    "New-Python-Project" = {
      description = "A new Python project"
      visibility  = "public"
      template = {
        repository = "Python-Template"
      }
    }
  }
}
```

The `template` block points to an existing repository in `aaranengineering`. If you create a new
template in this configuration, first set `is_template = true` on its entry and apply that change.
Then add the new repository entry and set its `template.repository` to the template's name.
`include_all_branches` defaults to `false`; set it to `true` to copy every branch.

The `try(..., fallback)` calls in `infra/repos.tf` use the fallback when an optional field is absent:
repositories without `is_template` are treated as non-templates (`false`), and repositories without
`template` are created without a source template (`null`).

The reusable module in `modules/github-repos/` creates one repository per entry. Public
repositories also get a `production` environment requiring approval from the user configured by
`github_environment_reviewer` (default: `aaranbhambra-jpg`). Private repositories can be created,
but required-reviewer environments are not available for private repositories on the current
GitHub plan. A deployment job must reference `environment: production` to be gated by the
environment.

## GitHub Actions

- Pull requests that change `infra/` or `modules/` run the `Terraform Test` and `TFLint` workflows.
  `Terraform Test` runs formatting, Terraform initialization and validation, Terraform tests
  (when `*.tftest.hcl` files exist), and a plan. The plan job is skipped for forked pull requests
  because GitHub does not provide repository secrets to those workflows.
- Merging to `main` creates a production plan. The `deploy` job uses the GitHub `production`
  environment and waits for its required reviewer before applying the plan.
- The Terraform workflows use the `GH_APP_ID` Actions variable and `GH_APP_PRIVATE_KEY` secret
  to create short-lived GitHub App tokens. The app must be installed on `aaranengineering` and
  have repository administration write permission. The test workflow uses its built-in
  `GITHUB_TOKEN` to post plan comments. The app installation is selected by owner rather than
  using a personal access token; the token action resolves the installation for that owner, so
  `GH_APP_INSTALLATION_ID` does not need to be passed separately.

Terraform state is stored in the GitLab-managed state `github-management` in project
`89601103`, using the GitLab HTTP backend configured in `infra/backend.tf`. The workflows provide
the `GITLAB_TF_TOKEN` GitHub Actions secret to Terraform at runtime. The token must have
permission to read and write/lock Terraform state in the GitLab project (for a fine-grained token,
grant Terraform State Read, Create, and Lock permissions). Keep the token in Actions secrets; do
not put credentials in Terraform backend configuration or commit them to the repository.
