resource "aws_glue_workflow" "enterprise_sales" {
  name        = "enterprise-sales-daily-workflow"
  description = "Daily enterprise sales ETL workflow"
}
resource "aws_glue_trigger" "start_bronze_to_silver" {
  name          = "start-bronze-to-silver"
  type          = "ON_DEMAND"
  workflow_name = aws_glue_workflow.enterprise_sales.name

  actions {
    job_name = aws_glue_job.customers_bronze_to_silver.name
  }

  actions {
    job_name = aws_glue_job.orders_bronze_to_silver.name
  }

  actions {
    job_name = aws_glue_job.products_bronze_to_silver.name
  }

  actions {
    job_name = aws_glue_job.inventory_bronze_to_silver.name
  }

  actions {
    job_name = aws_glue_job.payments_bronze_to_silver.name
  }
}
resource "aws_glue_trigger" "start_silver_to_gold" {
  name          = "start-silver-to-gold-v4"
  type          = "CONDITIONAL"
  workflow_name = aws_glue_workflow.enterprise_sales.name
  start_on_creation = true

  actions {
    job_name = aws_glue_job.silver_to_gold_sales.name
  }

  predicate {
    logical = "AND"

    conditions {
      job_name         = aws_glue_job.customers_bronze_to_silver.name
      state            = "SUCCEEDED"
      logical_operator = "EQUALS"
    }

    conditions {
      job_name         = aws_glue_job.orders_bronze_to_silver.name
      state            = "SUCCEEDED"
      logical_operator = "EQUALS"
    }

    conditions {
      job_name         = aws_glue_job.products_bronze_to_silver.name
      state            = "SUCCEEDED"
      logical_operator = "EQUALS"
    }

    conditions {
      job_name         = aws_glue_job.inventory_bronze_to_silver.name
      state            = "SUCCEEDED"
      logical_operator = "EQUALS"
    }

    conditions {
      job_name         = aws_glue_job.payments_bronze_to_silver.name
      state            = "SUCCEEDED"
      logical_operator = "EQUALS"
    }
  }
}
