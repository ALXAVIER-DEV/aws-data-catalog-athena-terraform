variable "database_name" {
  description = "Name of Glue Database"
  type        = string
}

variable "crawler_name" {
  description = "Name of Glue Crawler"
  type        = string
}

variable "crawler_role_arn" {
  description = "ARN of AIM Crawler Role"
  type        = string
}

variable "source_dataset_uri" {
  description = "URI of the source dataset for the S3"
  type        = string

  validation {
    condition = (
      startswith(var.source_dataset_uri, "s3://") &&
      endswith(var.source_dataset_uri, "/") &&
      !strcontains(var.source_dataset_uri, "*")

    )
    error_message = "Source dataset URI must not start with '/', '*', or '?'"
  }
}

variable "dataset_format" {
  description = "Dataset format"
  type        = string
  default     = "parquet"

  validation {
    condition = contains(
      ["csv", "parquet"],
      var.dataset_format
    )
    error_message = "Format must be csv or parquet"
  }
}

variable "table_prefix" {
  description = "Prefix of the catalog tables"
  type        = string
  default     = "tbl_"
}

variable "crawler_schedule" {
  description = "Schedule for the Glue Crawler"
  type        = string
  default     = null
}

variable "csv_delimiter" {
  description = "Delimiter for CSV files"
  type        = string
  default     = ","

}

variable "csv_header" {
  description = "Columns of header CSV"
  default     = []
}

variable "recrawl_behavior" {
  description = "Behavior of the Glue Crawler when recrawling"
  type        = string
  default     = "CRAWL_EVERYTHING"

  validation {
    condition = contains(
      ["CRAWL_EVERYTHING",
      "CRAWL_NEW_FOLDERS_ONLY"],
      var.recrawl_behavior
    )
    error_message = "Recrawler behavior must be CRAWL_EVERYTHING or CRAWL_NEW_FOLDERS_ONLY"
  }
}

