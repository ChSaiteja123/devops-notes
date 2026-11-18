output "bucket_name" {
  description = "Name of the private, versioned S3 learning bucket."
  value       = aws_s3_bucket.learning.bucket
}

output "bucket_arn" {
  description = "ARN of the S3 learning bucket."
  value       = aws_s3_bucket.learning.arn
}

output "queue_url" {
  description = "URL of the encrypted SQS learning queue."
  value       = aws_sqs_queue.learning.url
}

output "queue_arn" {
  description = "ARN of the SQS learning queue."
  value       = aws_sqs_queue.learning.arn
}

output "topic_arn" {
  description = "ARN of the SNS learning topic."
  value       = aws_sns_topic.learning.arn
}

output "table_name" {
  description = "Name of the on-demand DynamoDB learning table."
  value       = aws_dynamodb_table.learning.name
}

output "table_arn" {
  description = "ARN of the DynamoDB learning table."
  value       = aws_dynamodb_table.learning.arn
}
