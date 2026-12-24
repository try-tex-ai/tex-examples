# Metrics digest

Yesterday's signups, daily active users and activation from PostHog, and
new revenue, subscriptions and failed payments from Stripe, each beside
its 7-day average, the unusual ones first. Tell it in its chat which
metrics to add or when a number is unusual, and the curator files it
under `metrics/`.

Before you apply, add PostHog and Stripe in Tex from Tools, New tool.
After you apply, press Connect on the agent's row of each tool's page.
`posthog_tool` and `stripe_tool`
name them if you named them otherwise. It answers in Tex and posts
nowhere: its instructions write in the answer what they would post to
Slack. Stripe's and PostHog's tools can also write (a refund, a feature
flag): on each tool's page in Tex, set those functions to Approve or
Never before you press Run. `schedules = true` runs it each weekday at 08:00 UTC.
