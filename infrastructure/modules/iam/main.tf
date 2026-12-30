data "aws_partition" "current" {}

locals {
  partition = data.aws_partition.current.partition


  catalog_arn = join(":", [
    "arn",
    local.partition,
    "glue",
    var.aws_region,
    var.account_id,
    "catalog"
  ])

  database_arn = join(":", [
    "arn",
    local.partition,
    "glue",
    var.aws_region,
    var.account_id,
    "database/${var.database_name}"

  ])

  table_arn = join(":", [
    "arn",
    local.partition,
    "glue",
    var.aws_region,
    var.account_id,
    "table/${var.database_name}/*"
  ])
}

# ==================================================
# TRUST POLICY
# ==================================================

data "aws_iam_policy_document" "glue_trust" {
  statement {
    sid     = "AllowGlueAssumeRole"
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["glue.amazonaws.com"]
    }
  }
}

# ==================================================
# GLUE IAM ROLE   
# ==================================================

resource "aws_iam_role" "glue" {
  name               = var.role_name
  assume_role_policy = data.aws_iam_policy_document.glue_trust.json
}

# ==================================================
# GLUE PERMISSIONS 
# ==================================================

data "aws_iam_policy_document" "glue_permissions" {

  statement {
    sid    = "ReadBucketMetadata"
    effect = "Allow"

    actions = [
      "s3:GetBucketLocation"
    ]
    resources = [
      var.source_bucket_arn,

    ]

  }
  # List authorized objects in prefix
  statement {
    sid    = "ListSourceDataset"
    effect = "Allow"

    actions = [
      "s3:ListBucket"
    ]
    resources = [
      var.source_bucket_arn
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"

      values = [
        var.source_prefix,
        "${var.source_prefix}/*"
      ]
    }

  }
  # Read Parquet files
  statement {
    sid    = "ReadSourceDataset"
    effect = "Allow"

    actions = [
      "s3:GetObject"
    ]
    resources = [
      "${var.source_bucket_arn}/${var.source_prefix}/*"
    ]

  }
  # Read Glue Databese
  statement {
    sid    = "ReadGlueDatabase"
    effect = "Allow"

    actions = [
      "glue:GetDatabase"
    ]
    resources = [
      local.catalog_arn,
      local.database_arn,

    ]
  }
  # Manage Tables and Partitions
  statement {
    sid    = "ManageCatalogMetadata"
    effect = "Allow"

    actions = [
      "glue:GetTable",
      "glue:GetTables",
      "glue:CreateTable",
      "glue:UpdateTable",
      "glue:GetPartition",
      "glue:GetPartitions",
      "glue:BatchCreatePartition",
      "glue:CreatePartition",
      "glue:UpdatePartition",
      "glue:BatchUpdatePartition",
    ]
    resources = [
      local.catalog_arn,
      local.database_arn,
      local.table_arn
    ]

  }
  # CludWatch Logs
  statement {
    sid    = "WriteCrawlerLogs"
    effect = "Allow"

    actions = [
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:PutLogEvents"
    ]
    resources = [
      "arn:${local.partition}:logs:${var.aws_region}:${var.account_id}:log-group:/aws-glue/crawlers*"
    ]
  }



  #===================================================
  # CLOUDWATCH LOGS
  #===================================================

  # statement {
  #   sid    = "WriteCrawlerLogs"
  #   effect = "Allow"

  #   actions = [
  #     "logs:CreateLogGroup",
  #     "logs:CreateLogStream",
  #     "logs:PutLogEvents"
  #   ]

  #   resources = [
  #     "arn:aws:logs:${var.aws_region}:${var.account_id}:log-group:/aws-glue/crawlers*"
  #   ]

  # }

  #===================================================
  # CLOUDWATCH METRICS - NEW STATEMENT
  #===================================================

  statement {
    sid    = "PublishGlueMetrics"
    effect = "Allow"

    actions = [
      "cloudwatch:PutMetricData"
    ]

    resources = ["*"]

    condition {
      test     = "StringEquals"
      variable = "cloudwatch:namespace"
      values   = ["Glue"]
    }
  }
}
# ==================================================
# IAM POLICY
# ==================================================

resource "aws_iam_policy" "glue" {
  name        = "${var.role_name}-policy"
  description = "Least privilege policy for Glue Crawler"

  policy = data.aws_iam_policy_document.glue_permissions.json
}

# ==================================================
# ATTACH POLICY
# ==================================================

resource "aws_iam_role_policy_attachment" "glue" {
  role       = aws_iam_role.glue.name
  policy_arn = aws_iam_policy.glue.arn
}

