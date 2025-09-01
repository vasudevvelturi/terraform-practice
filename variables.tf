
variable "aws_region" {
  description = "The AWS region to create resources in."
  default     = "us-west-2"
}

variable "instance_type" {
  description = "The type of EC2 instance to launch."
  default     = "t2.micro"
}

variable "ami_id" {
  description = "The AMI ID for the EC2 instances."
  default     = "ami-0bbc328167dee8f3c" # Example AMI for us-west-2, update if needed
}

variable "bucket_names" {
  description = "A list of names for the S3 buckets."
  type        = list(string)
  default     = ["my-terraform-bucket-1-unique", "my-terraform-bucket-2-unique"]
}

variable "sns_topic_names" {
  description = "A list of names for the SNS topics."
  type        = list(string)
  default     = ["my-terraform-topic-1", "my-terraform-topic-2"]
}

variable "sqs_queue_names" {
  description = "A list of names for the SQS queues."
  type        = list(string)
  default     = ["my-terraform-queue-1", "my-terraform-queue-2"]
}
