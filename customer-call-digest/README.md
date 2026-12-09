# Customer call digest

Reads Acme Corp's six recorded customer calls and names its customers'
top 5 needs, each with who raised it and a quote. Acme Corp and its calls
are invented: a sample Tex answers itself, so this runs with nothing
connected.

Apply it, press Run, then correct it in its chat ("we don't serve
franchises"): the curator files that under `acme/`, and the next run's
top 5 follows it without being told.

An org that started the console's demo already has its agent, its
knowledge base and the `sample-meetings` tool: apply this with
`name_prefix = "test-"` and `make_sample_tool = false` there. The
instructions are the console's, so they speak of its World tab.
