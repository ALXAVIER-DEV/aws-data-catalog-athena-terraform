# ==================================================
# GLUE DATA CATALOG DATABASE
# ==================================================

resource "aws_glue_catalog_database" "this" {
  name        = var.database_name
  description = "Glue Database for analytics datasets"

}

# ==================================================
# GLUE CRAWLER  
# ==================================================

resource "aws_glue_crawler" "this" {
  name          = var.crawler_name
  description   = "Glue Crawler for analytics datasets"
  database_name = aws_glue_catalog_database.this.name
  role          = var.crawler_role_arn
  table_prefix  = var.table_prefix
  schedule      = var.crawler_schedule
  classifiers   = local.classifier_names

  # ==================================================
  # S3 TARGETS
  # ==================================================

  s3_target {
    path = var.source_dataset_uri
  }

  # ==================================================
  # RECRAWLER POLICY
  # ==================================================

  recrawl_policy {
    recrawl_behavior = var.recrawl_behavior
  }

  # ==================================================
  # SCHEMA CHANGE POLICY
  # ==================================================

  schema_change_policy {
    update_behavior = local.schema_update_behavior
    delete_behavior = "LOG"
  }

  # ==================================================
  # CRAWLER CONFIGURATION
  # ==================================================

  configuration = jsonencode({
    Version = 1.0

    CrawlerOutput = {
      Partitions = {
        AddOrUpdateBehavior = "InheritFromTable"
      }
    }
  })

}
