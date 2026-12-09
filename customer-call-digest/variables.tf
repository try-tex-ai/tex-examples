variable "make_sample_tool" {
  description = "Make the sample-meetings tool. An org that started the console's demo has it already: set this to false there."
  type        = bool
  default     = true
}

variable "name_prefix" {
  description = "Put before the names of the knowledge base and the agent, such as \"test-\", to apply this beside the console's own demo, which uses the same names."
  type        = string
  default     = ""
}
