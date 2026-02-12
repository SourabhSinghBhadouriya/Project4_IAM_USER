output "user_arn" {
  description = "The ARN of the created user"
  value       = aws_iam_user.s3_user.arn

}

output "assigned_policy" {

  description = "The policy attached to the user"

  value       = var.s3_read_policy_arn
}
