output "source_bucket_name" {
  description = "Name of Source Bucket"
  value       = data.aws_s3_bucket.source.id
}

output "source_bucket_arn" {
  description = "ARN of Source Bucket"
  value       = data.aws_s3_bucket.source.arn
}

output "source_dataset_arn" {
  description = "ARN of source Dataset"
  value       = "s3://${data.aws_s3_bucket.source.arn}/${var.source_prefix}/*"
}

output "source_dataset_uri" {
  description = "URI of source Dataset Parquet files"
  value       = "s3://${data.aws_s3_bucket.source.id}/${var.source_prefix}/"
}

output "results_bucket_name" {
  description = "Name of Results Bucket"
  value       = aws_s3_bucket.results.id
}

output "results_bucket_arn" {
  description = "ARN of Results Bucket"
  value       = aws_s3_bucket.results.arn
}

output "results_output_location" {
  description = "Results output location for Athena queries"
  value       = "s3://${aws_s3_bucket.results.id}/athena/"
}