resource "tex_knowledge_base" "news" {
  name        = "${var.name_prefix}news"
  description = "What the team follows and how it likes its news brief."
  guidance    = "File what a person says about the topics, sources and companies they follow, and how they want the brief written, one page per subject under follows/ or style/."

  curator {
    model          = "claude-sonnet-5-6"
    tokens_per_day = 2500000
  }

  # The first page. Once the curator or a person changes it, it is
  # theirs: a later apply leaves it as it is.
  seed = {
    "follows/topics.md" = file("${path.module}/knowledge/follows/topics.md")
  }
}

resource "tex_agent" "news_brief" {
  name           = "${var.name_prefix}news-brief"
  model          = "claude-sonnet-5-6"
  knowledge_base = tex_knowledge_base.news.name
  instructions   = file("${path.module}/agents/news-brief.md")

  # Each weekday at 09:00 UTC, once you set schedules = true.
  dynamic "trigger" {
    for_each = var.schedules ? ["0 9 * * 1-5"] : []
    content {
      schedule = trigger.value
    }
  }

  sandbox {
    web_search = true
  }

  budget {
    sessions_per_day = 20
    max_turns        = 30
  }
}

output "agent" {
  description = "The agent to run."
  value       = tex_agent.news_brief.name
}
