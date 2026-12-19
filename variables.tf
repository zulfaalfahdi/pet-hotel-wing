variable "owner" {
  type        = string
  description = "Your first name, lowercase (used in tags and on the website)"
}

variable "location" {
  type        = string
  description = "Azure region for the wing"
  default     = "westeurope"
}

variable "wing_name" {
  type        = string
  description = "Name of the wing, for example \"Parrot Palace\""
}

variable "guests" {
  type        = list(string)
  description = "The pets staying in the wing (at least three)"
}
