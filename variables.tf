variable "user_name" {
  description = "IAM user name"
  type        = string
}

variable "role_name" {
  description = "IAM role name"
  type        = string
}

variable "trust_principal" {
  description = "Principal allowed to assume the role (e.g. { Service = \"ec2.amazonaws.com\" })"
  type        = map(string)
}

variable "policy_name" {
  description = "Policy name"
  type        = string
}

variable "policy_description" {
  description = "Policy description"
  type        = string
  default     = "Custom IAM policy"
}

variable "policy_json" {
  description = "JSON policy document"
  type        = any
}