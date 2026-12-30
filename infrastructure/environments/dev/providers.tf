provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.env
      ManagedBy   = "Terraform"
      Owner       = "DataEngineering"
      Cost_center = "DataAnalytics"
    }
  }
}
