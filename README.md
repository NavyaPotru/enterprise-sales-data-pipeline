# enterprise-sales-data-pipeline
End-to-end AWS data engineering pipeline using S3, Glue, PySpark, Redshift, Power BI, EventBridge, CloudWatch, SNS, CI/CD, and Terraform.
CSV / JSON / Database / API
            |
            v
       Amazon S3 Bronze
            |
            v
      AWS Glue + PySpark
            |
            v
       Amazon S3 Silver
            |
            v
    PySpark Joins/Aggregations
            |
            v
        Amazon S3 Gold
            |
            v
 Amazon Redshift Serverless
            |
            v
          Power BI

Automation:
EventBridge → Glue Workflow

Monitoring:
Glue Logs → CloudWatch → SNS → Email

Development:
GitHub → GitHub Actions → Pytest

Infrastructure:
Terraform → AWS


1. This project is an **end-to-end AWS sales data pipeline** for customer, order, product, inventory, and payment data.
2. Raw CSV and JSON files are first stored in the **Amazon S3 Bronze layer**.
3. **AWS Glue and PySpark** clean the data, remove duplicates, validate fields, and fix data types.
4. Clean records are written to the **Silver layer**, while invalid records can go to quarantine.
5. A Silver-to-Gold PySpark job joins the datasets and creates business-ready tables.
6. The **Gold layer** includes daily sales, customer sales, product performance, regional sales, payments, and inventory summaries.
7. Gold data is loaded into **Amazon Redshift Serverless** and used by **Power BI** for reporting.
8. **AWS Glue Workflow and EventBridge Scheduler** automate the daily pipeline execution.
9. **CloudWatch and SNS** monitor failures and send alerts, while **GitHub Actions** runs automated tests.
10. **Terraform** is used to manage the AWS infrastructure as code, making the pipeline easier to maintain and deploy.

11. “The product is an enterprise sales analytics platform. The problem was that sales, customer, payment, product, and inventory data was spread across different systems, which made reporting slow and inconsistent. I built an AWS-based data pipeline using S3, Glue, PySpark, Redshift, and Power BI to clean, integrate, and prepare the data for analytics. I also automated and monitored the pipeline using EventBridge, CloudWatch, and SNS. The outcome was a reliable automated reporting solution with better data quality, faster reporting, and less manual work.”
