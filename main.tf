
provider "aws" {
  region = var.aws_region
}

resource "aws_instance" "ec2_instances" {
  count         = 2
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "Terraform-Instance-${count.index + 1}"
  }
}

resource "aws_s3_bucket" "s3_buckets" {
  count         = 2
  bucket = element(var.bucket_names, count.index)

  tags = {
    Name = "Terraform-Bucket-${count.index + 1}"
  }
}

resource "aws_sns_topic" "sns_topics" {
  count = 2
  name  = element(var.sns_topic_names, count.index)
}

resource "aws_sqs_queue" "sqs_queues" {
  count = 2
  name  = element(var.sqs_queue_names, count.index)
}
