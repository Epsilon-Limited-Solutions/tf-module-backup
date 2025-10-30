output "vault_arn" {
  description = "Backup vault ARN"
  value       = aws_backup_vault.this.arn
}

output "plan_arn" {
  description = "Backup plan ARN"
  value       = aws_backup_plan.this.arn
}
