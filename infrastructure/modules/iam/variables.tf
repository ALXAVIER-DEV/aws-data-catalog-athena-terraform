variable "role_name" {
  description = "Name of role Glue Crawler"
  type        = string
}

variable "source_bucket_arn" {
  description = "ARN of the source S3 bucket"
  type        = string
}

variable "source_prefix" {
  description = "Prefix of the source S3 bucket"
  type        = string
}

variable "database_name" {
  description = "Name of the Athena database"
  type        = string
}

variable "account_id" {
  description = "AWS Account ID"
  type        = string
}

variable "aws_region" {
  description = "Aws Region"
  type        = string
}
