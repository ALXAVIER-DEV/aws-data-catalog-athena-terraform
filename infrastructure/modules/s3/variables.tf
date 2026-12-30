variable "source_bucket_name" {
  description = "The name of the source S3 bucket."
  type        = string
}

variable "source_prefix" {
  description = "Prefix of parquet files"
  type        = string
}

variable "results_bucket_name" {
  description = "The name of the result Athena bucket."
  type        = string
}

variable "results_retention_days" {
  description = "Retention of results"
  type        = number
  default     = 30
}