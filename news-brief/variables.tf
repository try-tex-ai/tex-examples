variable "schedules" {
  description = "Write the brief each weekday at 09:00 UTC. Off, it runs only when someone presses Run."
  type        = bool
  default     = false
}

variable "name_prefix" {
  description = "Put before the names of the knowledge base and the agent, such as \"test-\", to apply this beside another copy."
  type        = string
  default     = ""
}
