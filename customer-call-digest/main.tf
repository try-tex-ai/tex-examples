# Acme Corp's six customer calls, an invented company's: a sample Tex
# answers itself, so this runs with nothing connected. Its name is the
# one the instructions call. An org that started the console's demo has
# it already: set make_sample_tool = false there.
resource "tex_tool" "meetings" {
  count  = var.make_sample_tool ? 1 : 0
  name   = "sample-meetings"
  sample = "meetings"
}

resource "tex_knowledge_base" "demo" {
  name        = "${var.name_prefix}demo"
  description = "What Acme Corp's team has told its agents about its customers and what matters to them."
  guidance    = "File what a person says about Acme Corp's customers, market and priorities under acme/, one page per subject."

  curator {
    model          = "claude-opus-5-6"
    tokens_per_day = 2500000
  }

  # The first page. Once the curator or a person changes it, it is
  # theirs: a later apply leaves it as it is.
  seed = {
    "acme/about.md" = file("${path.module}/knowledge/acme/about.md")
  }
}

resource "tex_agent" "demo" {
  name           = "${var.name_prefix}demo"
  model          = "claude-opus-5-6"
  knowledge_base = tex_knowledge_base.demo.name
  instructions   = file("${path.module}/agents/demo.md")

  tools {
    mcp = [{ server = var.make_sample_tool ? tex_tool.meetings[0].name : "sample-meetings" }]
  }

  budget {
    sessions_per_day = 20
    max_turns        = 30
  }
}

output "agent" {
  description = "The agent to run."
  value       = tex_agent.demo.name
}
