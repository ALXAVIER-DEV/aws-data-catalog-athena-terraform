# ==================================================
# STORAGE MODULE
# ==================================================

module "s3" {
  source = "../../modules/s3"

  source_bucket_name = var.source_bucket_name
  source_prefix      = var.source_prefix

  results_bucket_name    = local.results_bucket_name
  results_retention_days = var.results_retention_days

}

# ==================================================
# IAM MODULE
# ==================================================

module "iam" {
  source = "../../modules/iam"

  role_name = local.glue_role_name

  source_bucket_arn = module.s3.source_bucket_arn
  source_prefix     = var.source_prefix

  database_name = local.database_name

  account_id = local.account_id
  aws_region = var.aws_region
}

module "glue" {

  source = "../../modules/glue"

  database_name = local.glue_database_name

  crawler_name = local.glue_crawler_name

  crawler_role_arn = module.iam.glue_role_arn

  source_dataset_uri = module.s3.source_dataset_uri

  dataset_format = var.dataset_format

  csv_delimiter = var.csv_delimiter

  csv_header = var.csv_header

  table_prefix = "tbl_"

  crawler_schedule = null

  recrawl_behavior = "CRAWL_EVERYTHING"


}