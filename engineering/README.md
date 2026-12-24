# Engineering

Three agents on one `engineering` knowledge base, so what a person
teaches one ("ignore the staging project") the others read too:

- **sentry-to-linear:** files a Linear issue for each new Sentry error,
  with its likely cause from the stack trace. Each issue or comment it
  writes waits for a person's approval in its session: `linear_writes`
  lists Linear's writing functions it holds. Check them against the
  functions Linear's tool page in Tex lists, since one left out runs
  without approval.
- **changelog:** each Monday, release notes from the last week's merged
  pull requests, as its answer.
- **deploy-watch:** every two hours, each failed Vercel deploy and the
  commit that likely broke it, as its answer. It posts nowhere.

Before you apply, add the tools each one needs in Tex from Tools, New
tool (Sentry and Linear; GitHub; Vercel and GitHub). After you apply,
press Connect on each agent's row of each tool's page. Sentry's and Vercel's tools can write too
(resolving an issue, a redeploy): on each tool's page, set those
functions to Approve or Never before you press Run. `agents` picks which to make. GitHub is a CLI
tool, whose writes Tex cannot hold for approval: the changelog's and
the deploy watch's instructions use it only to read.
`schedules = true` runs the changelog and the deploy watch on theirs.

The [pull request reviewer](https://github.com/try-tex-ai/tex-engineering-pr-reviewer)
reads an `engineering` knowledge base too. Apply it with `knowledge_base`
set to another name, or one of the two with `name_prefix`, since both
make theirs.
