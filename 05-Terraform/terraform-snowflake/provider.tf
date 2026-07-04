variable "snowflake_organization" { type = string }
variable "snowflake_account"      { type = string }
variable "snowflake_user"         { type = string }

provider "snowflake" {
  organization_name = var.snowflake_organization
  account_name       = var.snowflake_account
  user               = var.snowflake_user
  authenticator      = "EXTERNALBROWSER"
  role               = "SNOWFLAKE_LEARNING_ROLE"
  warehouse          = "SNOWFLAKE_LEARNING_WH"

  preview_features_enabled = ["snowflake_table_resource"]
}

