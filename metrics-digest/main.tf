resource "tex_knowledge_base" "metrics" {
  name        = "${var.name_prefix}metrics"
  description = "The metrics the team watches, where each comes from, and what counts as unusual."
  guidance    = "File what a person says about the metrics the team watches, the PostHog events and Stripe figures behind them, and when a number is unusual, one page per subject under metrics/."

  curator {
    model          = "claude-opus-5-6"
    tokens_per_day = 2500000
  }

  # The first page. Once the curator or a person changes it, it is
  # theirs: a later apply leaves it as it is.
  seed = {
    "metrics/watch.md" = file("${path.module}/knowledge/metrics/watch.md")
  }
}

resource "tex_agent" "metrics_digest" {
  name           = "${var.name_prefix}metrics-digest"
  model          = "claude-opus-5-6"
  knowledge_base = tex_knowledge_base.metrics.name
  instructions   = file("${path.module}/agents/metrics-digest.md")

  # Each weekday at 08:00 UTC, once you set schedules = true.
  dynamic "trigger" {
    for_each = var.schedules ? ["0 8 * * 1-5"] : []
    content {
      schedule = trigger.value
    }
  }

  # Each tool with the agent's own account, which an admin connects on
  # the tool's page in Tex.
  tools {
    mcp = [
      { server = var.posthog_tool, as = "agent" },
      { server = var.stripe_tool, as = "agent" },
    ]
  }

  budget {
    sessions_per_day = 20
    max_turns        = 30
  }
}

output "agent" {
  description = "The agent to run."
  value       = tex_agent.metrics_digest.name
}
