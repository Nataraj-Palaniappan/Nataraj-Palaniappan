# In real world scenario, it's less common to usually create a table using terraform & it's usually achieved using DBT.
# In this example, I've created a table as a 1st step in learning terraform

resource "snowflake_table" "demo_table" {
  database = "SNOWFLAKE_LEARNING_DB"
  schema   = "LEARNING_SCHEMA"
  name     = "MY_FIRST_TF_TABLE"

  column {
    name = "ID"
    type = "NUMBER(38,0)"
  }
  column {
    name = "NAME"
    type = "VARCHAR(100)"
  }
  column {
    name = "CREATED_AT"
    type = "TIMESTAMP_NTZ(9)"
  }
}

resource "snowflake_resource_monitor" "analytics_budget" {
  name             = "ANALYTICS_MONTHLY_BUDGET"
  credit_quota     = 100
  frequency        = "MONTHLY"
  start_timestamp  = "IMMEDIATELY"
  notify_triggers  = [75, 90]
  suspend_trigger  = 100
  suspend_immediate_trigger = 110
}

resource "snowflake_warehouse" "analytics_wh" {
  name             = "ANALYTICS_WH"
  warehouse_size   = "XSMALL"
  auto_suspend     = 60
  auto_resume      = true
  initially_suspended = true
  resource_monitor = snowflake_resource_monitor.analytics_budget.name

  comment = "Warehouse for analytics team, managed by Terraform"
}