output "aws_account_id" {
  description = "Aws Account used"
  value       = local.account_id
}

output "aws_region" {
  description = "Aws Region used"
  value       = var.aws_region
}

output "source_dataset_uri" {
  description = "Source dataset URI"
  value       = module.s3.source_dataset_uri
}

output "results_bucket_name" {
  description = "Results bucket name"
  value       = module.s3.results_bucket_name
}

output "athena_output_location" {
  description = "Resuslts destination for Athena queries"
  value       = module.s3.results_output_location
}

#-------------------------------------------
# GLUE OUTPUTS
#-------------------------------------------


output "glue_role_arn" {
  description = "Glue role ARN"
  value       = module.iam.glue_role_arn
}

output "database_name" {
  description = "Glue database name"
  value       = module.glue.database_name
}

output "database_arn" {
  description = "ARN of database glue"
  value       = module.glue.database_arn
}

output "crawler_name" {
  description = "Name of the Glue Crawler"
  value       = module.glue.crawler_name
}

output "crawler_arn" {
  description = "ARN of the Glue Crawler"
  value       = module.glue.crawler_arn
}

output "classifier_name" {
  description = "Classifier used"
  value       = module.glue.classifier_names

}

output "dataset_format" {
  description = "Format of the Dataset"
  value       = module.glue.dataset_format
}