# Tex examples

Agents for [Tex](https://trytex.ai), each defined as Terraform for the
[try-tex-ai/tex](https://registry.terraform.io/providers/try-tex-ai/tex/latest)
provider. Each agent reads a knowledge base that a curator keeps: correct
a run in its chat, and the next run follows the correction without being
told again.

## Teams' agents, each in its own repository

| Team | Repository | What it does |
|---|---|---|
| Marketing | [tex-marketing-ai-search-competitor-watch](https://github.com/try-tex-ai/tex-marketing-ai-search-competitor-watch) | Each week, whether AI answers name your product for your buyers' questions, and what your competitors shipped. |
| SRE | [tex-sre-incident-diagnosis](https://github.com/try-tex-ai/tex-sre-incident-diagnosis) | Diagnoses an incident from PagerDuty, Datadog, CloudWatch and Sentry, and answers in its Slack thread. Changes nothing. |
| Security | [tex-security-zero-day-responder](https://github.com/try-tex-ai/tex-security-zero-day-responder) | Checks each new zero-day briefing against what you run, and says what is affected and who owns it. |
| Engineering | [tex-engineering-pr-reviewer](https://github.com/try-tex-ai/tex-engineering-pr-reviewer) | Reviews pull requests against your team's conventions, flagging what would break. |

## Smaller agents, here

Each folder but research-desk is the agent Tex's console offers as a
starter, made to post nowhere: an agent that would post to Slack writes
in its answer what it would post. Their tools are your own accounts, and
can write: before you press Run, open each tool's page in Tex and set
the functions that write to Approve, so a call waits for a person, or
Never. Tex lists them there.

| Folder | Agents | Needs |
|---|---|---|
| [customer-call-digest](customer-call-digest) | Reads six sample customer calls and names the top 5 customer needs. | nothing: it runs on sample data |
| [news-brief](news-brief) | Searches the web for what your team follows and writes a 5-line brief. | nothing |
| [research-desk](research-desk) | Two agents as a team: a lead splits your question, gives each part to a researcher, and writes one answer from what comes back. | nothing |
| [metrics-digest](metrics-digest) | Yesterday's signups, activity and revenue, with what moved. | PostHog, Stripe |
| [engineering](engineering) | Sentry errors filed in Linear, a weekly changelog, and failed Vercel deploys with the commit that likely broke them, all on one knowledge base. | Sentry and Linear, GitHub, Vercel |

## Run one

You need a Tex org and [Terraform](https://developer.hashicorp.com/terraform/install) 1.11 or later.
To run an agent, the org also needs credit (Settings, Billing, from $5).
Model tokens can go on your own API key instead (Settings, Model keys), but
run minutes still use credit.

1. In Tex, as an admin, open Settings, API tokens, and make a token.
2. For a folder that needs tools, add each in Tex from Tools, New tool.
3. Apply the folder:

   ```sh
   git clone https://github.com/try-tex-ai/tex-examples
   cd tex-examples/news-brief
   export TEX_API_KEY=...   # the token
   terraform init
   terraform apply
   ```

4. In Tex, open the page of each tool people sign in to and press Connect
   on the agent's row.
5. Open the agent and press Run.

Nothing runs on a schedule until you set `schedules = true`. The
knowledge base's first page is a seed: once the curator or a person
changes it, a later `terraform apply` leaves it as it is.

## License

MIT
