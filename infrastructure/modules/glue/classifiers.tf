#================================================
# CSV Classifier
#================================================

resource "aws_glue_classifier" "csv" {
  count = local.is_csv ? 1 : 0
  name  = local.classifier_name

  csv_classifier {

    delimiter              = var.csv_delimiter
    contains_header        = "PRESENT"
    header                 = length(var.csv_header) > 0 ? var.csv_header : null
    quote_symbol           = "\""
    allow_single_column    = false
    disable_value_trimming = false
  }
}