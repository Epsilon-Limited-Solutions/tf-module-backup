locals {
  common_tags = merge(var.tags, {
    Environment = var.environment
    ManagedBy   = "Terraform"
    Module      = "tf-module-backup"
  })
}

resource "aws_backup_vault" "this" {
  kms_key_arn = var.kms_key_arn
  name        = var.vault_name

  tags = local.common_tags
}

resource "aws_backup_plan" "this" {
  name = var.plan_name

  rule {
    completion_window = var.completion_window
    rule_name         = var.rule_name
    schedule          = var.schedule
    start_window      = var.start_window
    target_vault_name = aws_backup_vault.this.name

    lifecycle {
      cold_storage_after = var.cold_storage_after_days
      delete_after       = var.delete_after_days
    }
  }

  tags = local.common_tags
}

resource "aws_iam_role" "backup" {
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "backup.amazonaws.com"
      }
    }]
  })
  name = "${var.plan_name}-backup-role"

  tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "backup" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForBackup"
  role       = aws_iam_role.backup.name
}

resource "aws_backup_selection" "this" {
  count = length(var.resource_arns) > 0 || length(var.selection_tags) > 0 ? 1 : 0

  iam_role_arn = aws_iam_role.backup.arn
  name         = "${var.plan_name}-selection"
  plan_id      = aws_backup_plan.this.id
  resources    = var.resource_arns

  dynamic "selection_tag" {
    for_each = var.selection_tags

    content {
      key   = selection_tag.value.key
      type  = "STRINGEQUALS"
      value = selection_tag.value.value
    }
  }
}
