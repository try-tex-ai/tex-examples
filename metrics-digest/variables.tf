variable "schedules" {
  description = "Run the digest each weekday at 08:00 UTC. Off, it runs only when someone presses Run."
  type        = bool
  default     = false
}

variable "posthog_tool" {
  description = "Your Tex org's PostHog tool, as Tools, New tool, PostHog names it."
  type        = string
  default     = "posthog"
}

variable "stripe_tool" {
  description = "Your Tex org's Stripe tool, as Tools, New tool, Stripe names it."
  type        = string
  default     = "stripe"
}

variable "name_prefix" {
  description = "Put before the names of the knowledge base and the agent, such as \"test-\", to apply this beside another copy."
  type        = string
  default     = ""
}
