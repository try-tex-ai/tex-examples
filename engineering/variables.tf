variable "agents" {
  description = "Which of the team's agents to make: sentry-to-linear (needs Sentry and Linear), changelog (GitHub) and deploy-watch (Vercel and GitHub). Add each one's tools in Tex first, and connect them after you apply."
  type        = list(string)
  default     = ["sentry-to-linear", "changelog", "deploy-watch"]
  validation {
    condition     = alltrue([for a in var.agents : contains(["sentry-to-linear", "changelog", "deploy-watch"], a)])
    error_message = "Each is sentry-to-linear, changelog or deploy-watch."
  }
}

variable "schedules" {
  description = "Run the changelog each Monday at 09:00 UTC and the deploy watch every two hours. Off, they run only when someone presses Run. Sentry to Linear runs when started."
  type        = bool
  default     = false
}

variable "linear_writes" {
  description = "Linear's functions that write, each held for a person's approval in the session. Check them against the functions Linear's tool page in Tex lists: a function left out runs without approval."
  type        = list(string)
  default     = ["create_issue", "update_issue", "create_comment", "create_project", "update_project", "create_issue_label"]
}

variable "sentry_tool" {
  description = "Your Tex org's Sentry tool, as Tools, New tool, Sentry names it."
  type        = string
  default     = "sentry"
}

variable "linear_tool" {
  description = "Your Tex org's Linear tool, as Tools, New tool, Linear names it."
  type        = string
  default     = "linear"
}

variable "github_tool" {
  description = "Your Tex org's GitHub tool, as Tools, New tool, GitHub names it."
  type        = string
  default     = "github"
}

variable "vercel_tool" {
  description = "Your Tex org's Vercel tool, as Tools, New tool, Vercel names it."
  type        = string
  default     = "vercel"
}

variable "name_prefix" {
  description = "Put before the names of the knowledge base and the agents, such as \"test-\", to apply this beside another copy."
  type        = string
  default     = ""
}
