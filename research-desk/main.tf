# The two agents name each other, so each is written by name here: a
# reference from each to the other would be a cycle.
locals {
  lead       = "${var.name_prefix}research-lead"
  researcher = "${var.name_prefix}researcher"
}

resource "tex_knowledge_base" "research" {
  name        = "${var.name_prefix}research"
  description = "Which sources the team trusts, and how it likes its research written."
  guidance    = "File what a person says about sources to trust or avoid, and how they want research split up and written, one page per subject under research/."

  curator {
    model          = "claude-sonnet-5-5"
    tokens_per_day = 2500000
  }

  # The first page. Once the curator or a person changes it, it is
  # theirs: a later apply leaves it as it is.
  seed = {
    "research/sources.md" = file("${path.module}/knowledge/research/sources.md")
  }
}

# Splits a question into parts, gives each to the researcher as a task,
# and writes the answer from what comes back.
resource "tex_agent" "lead" {
  name           = local.lead
  model          = "claude-sonnet-5-5"
  knowledge_base = tex_knowledge_base.research.name
  instructions   = templatefile("${path.module}/agents/research-lead.md", { researcher = local.researcher })

  # People message it. The researcher is named so that it can report back.
  allowed_message_senders = ["member", "agent:${local.researcher}"]

  budget {
    sessions_per_day = 20
    max_turns        = 30
  }
}

# Answers one part of a question. Each task it is given starts a session
# of its own, so the parts are researched side by side.
resource "tex_agent" "researcher" {
  name           = local.researcher
  model          = "claude-sonnet-5-5"
  knowledge_base = tex_knowledge_base.research.name
  instructions   = file("${path.module}/agents/researcher.md")

  # The lead may add tasks to its queue. Without "member", only admins
  # could message it themselves.
  allowed_message_senders = ["member", "agent:${local.lead}"]

  sandbox {
    web_search = true
  }

  budget {
    sessions_per_day = 100
    max_turns        = 30
  }
}

output "agent" {
  description = "The agent to ask."
  value       = tex_agent.lead.name
}
