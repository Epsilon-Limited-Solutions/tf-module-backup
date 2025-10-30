variable "vault_name" {
  description = "Backup vault name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}

variable "plan_name" {
  description = "Backup plan name"
  type        = string
}

variable "rule_name" {
  description = "Backup rule name"
  type        = string
  default     = "daily-backup"
}

variable "schedule" {
  description = "Cron schedule"
  type        = string
  default     = "cron(0 2 * * ? *)"
}

variable "start_window" {
  description = "Start window in minutes"
  type        = number
  default     = 60
}

variable "completion_window" {
  description = "Completion window in minutes"
  type        = number
  default     = 120
}

variable "delete_after_days" {
  description = "Delete after days"
  type        = number
  default     = 30
}

variable "cold_storage_after_days" {
  description = "Move to cold storage after days"
  type        = number
  default     = null
}

variable "resource_arns" {
  description = "Resource ARNs to backup"
  type        = list(string)
  default     = []
}

variable "selection_tags" {
  description = "Tags for resource selection"
  type = list(object({
    key   = string
    value = string
  }))
  default = []
}

variable "kms_key_arn" {
  description = "KMS key ARN"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}
