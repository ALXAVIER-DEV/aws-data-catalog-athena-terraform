locals {
  is_csv = var.dataset_format == "csv"

  classifier_name = "${var.crawler_name}-csv-classifier"

  classifier_names = local.is_csv ? [aws_glue_classifier.csv[0].name] : []

  schema_update_behavior = (var.recrawl_behavior == "CRAWL_NEW_FOLDERS_ONLY" ? "LOG" : "UPDATE_IN_DATABASE")
}