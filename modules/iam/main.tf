locals {
  bucket_pattern = "arn:aws:s3:::data-lake-*"
}

# 1. --- Data Engineer role ---

resource "aws_iam_role" "DataEngineerRole" {
  name = "DataEngineerRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "data_engineer_policies" {
  # description = "Attaches necessary policies for data engineering tasks, including S3 full access for data lake management, Glue console access for ETL development, Athena full access for querying, and Kinesis full access for streaming data processing. This role is designed to empower data engineers with the permissions needed to build and maintain the data lake infrastructure while ensuring they have the tools required for efficient data handling and analysis."
  for_each = toset([
    "arn:aws:iam::aws:policy/AmazonS3FullAccess",
    "arn:aws:iam::aws:policy/AWSGlueConsoleFullAccess",
    "arn:aws:iam::aws:policy/AmazonAthenaFullAccess",
    "arn:aws:iam::aws:policy/AmazonKinesisFullAccess",
  ])

  role       = aws_iam_role.DataEngineerRole.name
  policy_arn = each.value
}

# 2.--- Glue service role ---

resource "aws_iam_role" "GlueServiceRole" {
  name = "GlueServiceRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "glue.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "glue_service_policies" {
  # description = "Attaches essential policies for AWS Glue service role, including permissions for Glue operations, full access to S3 for data storage and retrieval, CloudWatch full access for monitoring and logging, and full access to AWS Glue Schema Registry for managing schemas. This role is critical for enabling AWS Glue to perform ETL tasks effectively while ensuring it has the necessary permissions to interact with other AWS services securely."
  for_each = toset([
    "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole",
    "arn:aws:iam::aws:policy/AmazonS3FullAccess",
    "arn:aws:iam::aws:policy/CloudWatchFullAccess",
    "arn:aws:iam::aws:policy/AWSGlueSchemaRegistryFullAccess",
  ])

  role       = aws_iam_role.GlueServiceRole.name
  policy_arn = each.value
}

# 3. --- Lambda execution role ---

resource "aws_iam_role" "LambdaExecutionRole" {
  name = "LambdaExecutionRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_execution_policies" {
  # description = "Attaches necessary policies for Lambda execution role, including basic execution permissions, DynamoDB full access for data storage, Kinesis read-only access for streaming data, S3 read-only access for object storage, and CloudWatch full access for monitoring and logging. This role is essential for enabling Lambda functions to interact with other AWS services securely." 
  for_each = toset([
    "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole",
    "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess",
    "arn:aws:iam::aws:policy/AmazonKinesisReadOnlyAccess",
    "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess",
    "arn:aws:iam::aws:policy/CloudWatchFullAccess",
  ])

  role       = aws_iam_role.LambdaExecutionRole.name
  policy_arn = each.value
}

# 4. --- Redshift service role ---

resource "aws_iam_role" "RedshiftServiceRole" {
  name = "RedshiftIAMRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "redshift.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "redshift_policies" {
  # description = "Attaches necessary policies for Redshift service role, including read-only access to S3 for data storage and retrieval, and full access to AWS Glue Console for ETL development. This role is critical for enabling Redshift to interact with other AWS services securely."
  for_each = toset([
    "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess",
    "arn:aws:iam::aws:policy/AWSGlueConsoleFullAccess",
  ])

  role       = aws_iam_role.RedshiftServiceRole.name
  policy_arn = each.value
}

# 5. --- Read-only analyst role ---

resource "aws_iam_role" "AnalystReadOnlyRole" {
  name = "AnalystReadOnlyRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "analyst_readonly_policies" {
  # description = "Attaches read-only policies for analyst role, including S3 read-only access for data retrieval, Athena full access for querying, Glue console access for ETL development, and CloudWatch read-only access for monitoring."
  for_each = toset([
    "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess",
    "arn:aws:iam::aws:policy/AmazonAthenaFullAccess",
    "arn:aws:iam::aws:policy/AWSGlueConsoleFullAccess",
    "arn:aws:iam::aws:policy/CloudWatchReadOnlyAccess",
  ])

  role       = aws_iam_role.AnalystReadOnlyRole.name
  policy_arn = each.value
}

# --- Custom data-lake bucket access policy ---

resource "aws_iam_policy" "datalake_bucket_access" {
  name        = "DataLakeBucketAccessPolicy"
  description = "Custom policy to access data lake S3 bucket with encryption enforcement. Allows read/write to data-lake-* buckets only. Blocks unencrypted uploads for compliance."

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ListDataLakeBucket"
        Effect = "Allow"
        Action = [
          "s3:ListBucket",
          "s3:GetBucketLocation",
        ]
        Resource = local.bucket_pattern
      },
      {
        Sid    = "ReadWriteDataLakeObjects"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
        ]
        Resource = "${local.bucket_pattern}/*"
      },
      {
        Sid      = "DenyUnencryptedUploads"
        Effect   = "Deny"
        Action   = "s3:PutObject"
        Resource = "${local.bucket_pattern}/*"
        Condition = {
          StringNotEquals = {
            "s3:x-amz-server-side-encryption" = "AES256"
          }
        }
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "data_engineer_datalake" {
  role       = aws_iam_role.DataEngineerRole.name
  policy_arn = aws_iam_policy.datalake_bucket_access.arn
}

resource "aws_iam_role_policy_attachment" "glue_service_datalake" {
  role       = aws_iam_role.GlueServiceRole.name
  policy_arn = aws_iam_policy.datalake_bucket_access.arn
}
