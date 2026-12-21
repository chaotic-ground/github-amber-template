module "repo" {
  source = "git::https://github.com/chaotic-ground/terraform-github-chaotic-repository?ref=v1.0.0"

  name        = "github-amber-template"
  description = "Template for small Amber libraries"
  topics      = ["amber", "amber-lang", "jura", "template"]
  is_template = true
  required_checks = [
    "actionlint",
    "amber",
    "no-long-comments",
    "repository-only",
    "rumdl",
    "semantic-pull-request",
    "taplo",
    "typos",
    "yamllint",
    "zizmor",
  ]
  github_actions = var.github_actions
}

import {
  id = "github-amber-template"
  to = module.repo.github_repository.this
}
import {
  for_each = var.github_actions ? {} : { alerts = 0 }
  id       = "github-amber-template"
  to       = module.repo.github_repository_vulnerability_alerts.this[each.value]
}
