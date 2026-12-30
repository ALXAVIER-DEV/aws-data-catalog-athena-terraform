data "aws_caller_identity" "current" {}

locals {
  account_id = data.aws_caller_identity.current.account_id

  name_prefix = "${var.project_name}-${var.env}"

  results_bucket_name = join("-", [local.name_prefix, local.account_id, var.aws_region, "results"])

  database_name = replace(local.name_prefix, "-", "_")

  glue_database_name = replace(local.name_prefix, "-", "_")

  glue_role_name = "${local.name_prefix}-${local.account_id}-glue-role"

  glue_crawler_name = "${local.name_prefix}-${local.account_id}-crawler"

  athena_workgroup_name = "${local.name_prefix}-${local.account_id}-workgroup"


}