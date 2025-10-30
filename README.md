# tf-module-backup

AWS Backup vault and plan for centralized backup management.

## Usage

```hcl
module "backup" {
  source = "./tf-module-backup"

  vault_name  = "production-backups"
  plan_name   = "daily-backup-plan"
  environment = "production"
  
  schedule           = "cron(0 2 * * ? *)"
  delete_after_days  = 30
  kms_key_arn        = module.kms.key_arn
  
  selection_tags = [
    {
      key   = "Backup"
      value = "true"
    }
  ]
}
```
