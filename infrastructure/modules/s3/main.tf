#=============================================
#    SOURCE BUCKET - EXISTING INFRASTRUCTURE
#=============================================

data "aws_s3_bucket" "source" {
  bucket = var.source_bucket_name
}

#=============================================
#    ATHENA RESULTS BUCKET
#=============================================

resource "aws_s3_bucket" "results" {
  bucket        = var.results_bucket_name
  force_destroy = false
}

#=============================================
#    BLOCK PUBLIC ACCESS    
#=============================================

resource "aws_s3_bucket_public_access_block" "results" {
  bucket = aws_s3_bucket.results.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

#=============================================
#    OBJECT OWNERSHIP
#=============================================

resource "aws_s3_bucket_ownership_controls" "results" {
  bucket = aws_s3_bucket.results.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

#=============================================
#    SERVER SIDE ENCRYPTION
#=============================================

resource "aws_s3_bucket_server_side_encryption_configuration" "results" {
  bucket = aws_s3_bucket.results.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

#=============================================
#    LIFECYCLE RULES
#=============================================

resource "aws_s3_bucket_lifecycle_configuration" "results" {
  bucket = aws_s3_bucket.results.id

  rule {
    id     = "expired-query-results"
    status = "Enabled"

    filter {
      prefix = ""
    }

    expiration {
      days = var.results_retention_days
    }

    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
}

#=============================================
#    ENFORCE HTTPS
#=============================================

data "aws_iam_policy_document" "results_tls" {
  statement {
    sid    = "DenyInsecureTransport"
    effect = "Deny"

    actions = ["s3:ListBucket"]

    resources = [
      aws_s3_bucket.results.arn,
      "${aws_s3_bucket.results.arn}/*"
    ]
    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "Bool"
      variable = "aws:SecureTransport"
      values   = ["false"]
    }
  }
}

resource "aws_s3_bucket_policy" "results" {
  bucket = aws_s3_bucket.results.id
  policy = data.aws_iam_policy_document.results_tls.json

  depends_on = [

    aws_s3_bucket_public_access_block.results
  ]
}