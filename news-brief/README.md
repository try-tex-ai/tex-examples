# News brief

Searches the web for news from the last day on what your team follows,
and answers with five lines, most important first, each with its source.
Until you say what you follow, it covers AI, developer tools and
security: tell it in its chat ("drop security, add Rust"), and the
curator files it under `follows/`.

It runs on Claude Sonnet, with the model provider's web search and no
other network. `schedules = true` runs it each weekday at 09:00 UTC.
