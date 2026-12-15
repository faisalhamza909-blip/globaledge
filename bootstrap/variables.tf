variable "budget_email" {
  description = "E-mail address for the monthly budget alerts"
  type        = string

  sensitive = true

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.budget_email))
    error_message = "budget_email must be a valid e-mail address."
  }
}
