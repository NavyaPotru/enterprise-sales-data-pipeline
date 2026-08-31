resource "aws_glue_job" "customers_bronze_to_silver" {
  name     = "customers-bronze-to-silver"
  role_arn = aws_iam_role.glue_role.arn

  command {
    name            = "glueetl"
    script_location = "s3://${aws_s3_bucket.data_lake.bucket}/scripts/customers_bronze_to_silver.py"
    python_version  = "3"
  }

  glue_version      = "5.1"
  worker_type       = "G.1X"
  number_of_workers = 2
  timeout           = 15
}

resource "aws_glue_job" "orders_bronze_to_silver" {
  name     = "orders-bronze-to-silver"
  role_arn = aws_iam_role.glue_role.arn

  command {
    name            = "glueetl"
    script_location = "s3://${aws_s3_bucket.data_lake.bucket}/scripts/orders_bronze_to_silver.py"
    python_version  = "3"
  }

  glue_version      = "5.1"
  worker_type       = "G.1X"
  number_of_workers = 2
  timeout           = 15
}

resource "aws_glue_job" "products_bronze_to_silver" {
  name     = "products-bronze-to-silver"
  role_arn = aws_iam_role.glue_role.arn

  command {
    name            = "glueetl"
    script_location = "s3://${aws_s3_bucket.data_lake.bucket}/scripts/products_bronze_to_silver.py"
    python_version  = "3"
  }

  glue_version      = "5.1"
  worker_type       = "G.1X"
  number_of_workers = 2
  timeout           = 15
}

resource "aws_glue_job" "inventory_bronze_to_silver" {
  name     = "inventory-bronze-to-silver"
  role_arn = aws_iam_role.glue_role.arn

  command {
    name            = "glueetl"
    script_location = "s3://${aws_s3_bucket.data_lake.bucket}/scripts/inventory_bronze_to_silver.py"
    python_version  = "3"
  }

  glue_version      = "5.1"
  worker_type       = "G.1X"
  number_of_workers = 2
  timeout           = 15
}

resource "aws_glue_job" "payments_bronze_to_silver" {
  name     = "payments-bronze-to-silver"
  role_arn = aws_iam_role.glue_role.arn

  command {
    name            = "glueetl"
    script_location = "s3://${aws_s3_bucket.data_lake.bucket}/scripts/payments_bronze_to_silver.py"
    python_version  = "3"
  }

  glue_version      = "5.1"
  worker_type       = "G.1X"
  number_of_workers = 2
  timeout           = 15
}

resource "aws_glue_job" "silver_to_gold_sales" {
  name     = "silver-to-gold-sales"
  role_arn = aws_iam_role.glue_role.arn

  command {
    name            = "glueetl"
    script_location = "s3://${aws_s3_bucket.data_lake.bucket}/scripts/silver_to_gold_sales.py"
    python_version  = "3"
  }

  glue_version      = "5.1"
  worker_type       = "G.1X"
  number_of_workers = 2
  timeout           = 15
}
