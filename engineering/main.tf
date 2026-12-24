# One knowledge base for the team's agents: a convention one of them is
# taught is read by the others too.
resource "tex_knowledge_base" "engineering" {
  name        = "${var.name_prefix}engineering"
  description = "The team's engineering conventions, and how it reviews, triages, ships and announces its code."
  guidance    = "File what a person says about how the team writes, reviews and tests code under conventions/, about its errors and where issues go under triage/, and about its deploys and release notes under releases/, one page per subject."

  curator {
    model          = "claude-opus-5-6"
    tokens_per_day = 2500000
  }

  # Each agent's first page. Once the curator or a person changes one,
  # it is theirs: a later apply leaves it as it is.
  seed = merge(
    contains(var.agents, "sentry-to-linear") ? {
      "triage/errors.md" = file("${path.module}/knowledge/triage/errors.md")
    } : {},
    contains(var.agents, "changelog") ? {
      "releases/changelog.md" = file("${path.module}/knowledge/releases/changelog.md")
    } : {},
    contains(var.agents, "deploy-watch") ? {
      "releases/deploys.md" = file("${path.module}/knowledge/releases/deploys.md")
    } : {},
  )
}

# Files a Linear issue for each new Sentry error. Each issue or comment
# it writes waits for a person's approval in its session.
resource "tex_agent" "sentry_to_linear" {
  count          = contains(var.agents, "sentry-to-linear") ? 1 : 0
  name           = "${var.name_prefix}sentry-to-linear"
  model          = "claude-opus-5-6"
  knowledge_base = tex_knowledge_base.engineering.name
  instructions   = file("${path.module}/agents/sentry-to-linear.md")

  tools {
    mcp = [
      { server = var.sentry_tool, as = "agent" },
      { server = var.linear_tool, as = "agent", policies = { for f in var.linear_writes : f => "approve" } },
    ]
  }

  budget {
    sessions_per_day = 20
    max_turns        = 30
  }
}

# Release notes from the last week's merged pull requests, as its answer.
resource "tex_agent" "changelog" {
  count          = contains(var.agents, "changelog") ? 1 : 0
  name           = "${var.name_prefix}changelog"
  model          = "claude-opus-5-6"
  knowledge_base = tex_knowledge_base.engineering.name
  instructions   = file("${path.module}/agents/changelog.md")

  # Each Monday at 09:00 UTC, once you set schedules = true.
  dynamic "trigger" {
    for_each = var.schedules ? ["0 9 * * 1"] : []
    content {
      schedule = trigger.value
    }
  }

  tools {
    mcp = [{ server = var.github_tool, as = "agent" }]
  }

  budget {
    sessions_per_day = 20
    max_turns        = 30
  }
}

# Each failed Vercel deploy and the commit that likely broke it, as its
# answer: it posts nowhere.
resource "tex_agent" "deploy_watch" {
  count          = contains(var.agents, "deploy-watch") ? 1 : 0
  name           = "${var.name_prefix}deploy-watch"
  model          = "claude-opus-5-6"
  knowledge_base = tex_knowledge_base.engineering.name
  instructions   = file("${path.module}/agents/deploy-watch.md")

  # Every two hours, once you set schedules = true.
  dynamic "trigger" {
    for_each = var.schedules ? ["0 */2 * * *"] : []
    content {
      schedule = trigger.value
    }
  }

  tools {
    mcp = [
      { server = var.vercel_tool, as = "agent" },
      { server = var.github_tool, as = "agent" },
    ]
  }

  budget {
    sessions_per_day = 20
    max_turns        = 30
  }
}

output "agents" {
  description = "The agents made, to run."
  value = concat(
    tex_agent.sentry_to_linear[*].name,
    tex_agent.changelog[*].name,
    tex_agent.deploy_watch[*].name,
  )
}
