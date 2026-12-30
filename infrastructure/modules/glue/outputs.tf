# ==================================================
# DATABASE OUTPUTS
# ==================================================

output "database_name" {
  description = "The name of the Glue database"
  value       = aws_glue_catalog_database.this.name
}

output "database_arn" {
  description = "The ARN of the Glue database"
  value       = aws_glue_catalog_database.this.arn
}


# ==================================================
# CRAWLER OUTPUTS
# ==================================================

output "crawler_name" {
  description = "The name of the Glue crawler"
  value       = aws_glue_crawler.this.name
}

output "crawler_arn" {
  description = "The ARN of the Glue crawler"
  value       = aws_glue_crawler.this.arn
}

# ==================================================
# CLASSIFIER OUTPUTS
# ==================================================

output "classifier_names" {
  description = "The names of the Glue classifiers"
  value       = local.classifier_names
}

output "dataset_format" {
  description = "The dataset format"
  value       = var.dataset_format
}