# Module 1.1 Lab: IAM Setup for Data Engineering

## Overview
This lab focuses on establishing a secure and structured Identity and Access Management (IAM) foundation for an AWS Data Engineering environment. Proper IAM configuration ensures that users, applications, and AWS services operate with the principle of least privilege, minimizing security risks while providing necessary access to build and maintain data pipelines.

## Objectives
By completing this module, the following outcomes are achieved:
* Understanding the role of access control in AWS.
* Designing and implementing purpose-built IAM roles.
* Applying the principle of least privilege.
* Writing custom IAM policies to enforce specific security requirements, such as data encryption.

## Implemented Roles

We created five distinct IAM roles to serve different operational needs within the data platform:

1. **DataEngineerRole**
   * **Purpose:** The primary role utilized by data engineers for building and managing data platforms.
   * **Permissions:** Broad access to essential services including Amazon S3, AWS Glue, Amazon Redshift, Amazon EMR, Amazon Kinesis, AWS Lambda, and Amazon CloudWatch.
   * **Security Context:** Provides the necessary flexibility to develop data pipelines while restricting administrative access to billing and account settings.

2. **GlueServiceRole**
   * **Purpose:** A service role assumed by AWS Glue during job execution.
   * **Permissions:** Targeted access to S3 for data processing, CloudWatch for logging, and Secrets Manager for retrieving database credentials.
   * **Security Context:** Ensures that automated ETL jobs cannot perform unintended actions outside their defined scope.

3. **LambdaExecutionRole**
   * **Purpose:** An execution role assigned to AWS Lambda functions for serverless data processing.
   * **Permissions:** Access to S3, Amazon DynamoDB, Kinesis, CloudWatch Logs, and Secrets Manager.
   * **Security Context:** Limits the potential impact if a Lambda function is exploited or compromised.

4. **RedshiftIAMRole**
   * **Purpose:** A service role designed for Amazon Redshift clusters.
   * **Permissions:** Read-only access to S3 for executing data copy operations and write access to CloudWatch for logging.
   * **Security Context:** Prevents Redshift from modifying source data in the data lake.

5. **AnalystReadOnlyRole**
   * **Purpose:** A read-only access role for data analysts and business intelligence teams.
   * **Permissions:** Read access to Redshift, Amazon Athena, Amazon QuickSight, and S3.
   * **Security Context:** Allows stakeholders to query data and generate insights without the risk of accidental data modification or deletion.

## Custom Policy Implementation

To enforce strict security and compliance requirements, a custom policy named `DataLakeBucketAccessPolicy` was developed. 

This policy ensures that:
* Access is restricted exclusively to designated data lake S3 buckets.
* Unencrypted data uploads are explicitly denied. This enforces AES256 server-side encryption, helping maintain compliance with data protection standards.

## Conclusion
The establishment of these IAM roles and policies forms the security bedrock of the AWS Data Engineering platform. By segregating duties and enforcing encryption policies, the infrastructure is secure, scalable, and prepared for the deployment of advanced data services in subsequent labs.
