output "glue_role_name" {
  description = "Name of Glue role"
  value       = aws_iam_role.glue.name
}

output "glue_role_arn" {
  description = "ARN of Glue role"
  value       = aws_iam_role.glue.arn

  depends_on = [
    aws_iam_role_policy_attachment.glue
  ]

}

output "glue_policy_arn" {
  description = "ARN of Glue policy"
  value       = aws_iam_policy.glue.arn
}
