variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "aws-data-catalog-athena-terraform"
}

variable "env" {
  description = "Environment name for tagging"
  type        = string
  default     = "dev"

  validation {
    condition = contains(["dev", "hml", "prod"], var.env
    )
    error_message = "Environment name must be one of: dev, hml, prod"
  }
}

variable "source_bucket_name" {
  description = "Name of the source S3 bucket"
  type        = string
}

variable "source_prefix" {
  description = "Prefix for the datasets parquet files in the source S3 bucket"
  type        = string
  default     = "portifolio-aws-store"

  validation {
    condition = (
      length(trimspace(var.source_prefix)) > 0 &&
      !startswith(var.source_prefix, "/") &&
      !endswith(var.source_prefix, "/") &&
      !strcontains(var.source_prefix, "*") &&
      !strcontains(var.source_prefix, "?")
    )
    error_message = "Source prefix must not start with '/', '*', or '?'"
  }
}


variable "results_retention_days" {
  description = "Retention of Athena query results in days"
  type        = number
  default     = 30
  validation {
    condition = (var.results_retention_days >= 1 &&
      floor(var.results_retention_days) == var.results_retention_days
    )
    error_message = "Retention days must be a positive integer"
  }

}

variable "dataset_format" {
  description = "Dataset format"
  type        = string
  default     = "parquet"
}

variable "csv_delimiter" {
  description = "Delimiter for CSV files"
  type        = string
  default     = ","
}

variable "csv_header" {
  description = "Header for CSV files"
  type        = list(string)
  default     = []
}