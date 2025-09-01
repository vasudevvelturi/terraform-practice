
output "ec2_instance_ids" {
  description = "The IDs of the created EC2 instances."
  value       = aws_instance.ec2_instances[*].id
}

output "s3_bucket_names" {
  description = "The names of the created S3 buckets."
  value       = aws_s3_bucket.s3_buckets[*].bucket
}

output "sns_topic_arns" {
  description = "The ARNs of the created SNS topics."
  value       = aws_sns_topic.sns_topics[*].arn
}

output "sqs_queue_urls" {
  description = "The URLs of the created SQS queues."
  value       = aws_sqs_queue.sqs_queues[*].id
}
