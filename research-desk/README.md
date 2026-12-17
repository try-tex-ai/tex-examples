# Research desk

Two agents that work as a team. Ask **research-lead** a question that
has several parts ("compare how Stripe, Adyen and Square price
in-person payments"). It splits the question, gives each part to
**researcher** as a task, and writes one answer from what comes back.

Each task starts a researcher session of its own, so the parts are
researched side by side, and each session links to the one that gave it
the work.

What makes it work is each agent's `allowed_message_senders`:

- `researcher` names `agent:research-lead`, so the lead may add tasks to
  its queue with Tex's `add_tasks` tool.
- `research-lead` names `agent:researcher`, so the lead hears how the
  tasks went once they have all ended.
- Both name `member`. Once the list names anyone, only those named and
  the org's admins may message the agent, and the members of a role it
  names may also allow its held calls.

Both run on Claude Sonnet. The researcher has the model provider's web
search, and neither has any other network. One question runs up to seven sessions: the lead's, and
one for each part.
