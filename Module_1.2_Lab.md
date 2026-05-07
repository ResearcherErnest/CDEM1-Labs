# Module 1.2 Lab: VPC, Subnets & Network Setup for Data Platform

## Overview
This lab covers the essential networking infrastructure required for a secure and scalable AWS Data Engineering platform. By establishing a well-architected Virtual Private Cloud (VPC), we ensure that sensitive data remains isolated from the public internet while allowing necessary services to communicate securely and cost-effectively.

## Objectives
By completing this module, the following outcomes are achieved:
* Understanding the principles of network security in AWS.
* Designing a multi-tiered network architecture suitable for data platforms.
* Configuring a production-ready VPC with layered security controls.
* Optimizing network costs by utilizing VPC endpoints instead of relying solely on NAT Gateways.

## Network Architecture

The network design follows a multi-tiered approach to separate public-facing resources from backend data systems. The infrastructure consists of the following components:

### 1. The Virtual Private Cloud (VPC)
* **CIDR Block:** `10.0.0.0/16`
* **Purpose:** Acts as the isolated container for all network resources, providing up to 65,536 private IP addresses.

### 2. Subnet Configuration
To balance security and availability, the network is segmented into three subnets across two Availability Zones:
* **Public Subnet (us-east-1a):** Hosts resources that require direct internet access, such as the NAT Gateway.
* **Private Subnet 1 (us-east-1a):** The primary database tier. Hosts critical components like Amazon RDS, ensuring they are completely isolated from inbound internet traffic.
* **Private Subnet 2 (us-east-1b):** The compute tier. Provides redundancy by running applications, EC2 instances, and AWS Glue jobs in a separate Availability Zone.

### 3. Gateways and Routing
* **Internet Gateway:** Attached to the VPC to enable inbound and outbound internet access for the public subnet.
* **NAT Gateway:** Positioned in the public subnet to allow resources in private subnets to securely access the internet for updates, without exposing them to inbound connections.
* **Route Tables:** Two route tables are configured. The public route table directs external traffic to the Internet Gateway, while the private route table directs outbound traffic to the NAT Gateway.

### 4. Security Groups
Security groups act as virtual firewalls to control traffic at the instance level:
* **Public Security Group:** Permits inbound HTTPS connections from anywhere.
* **Compute Security Group:** Allows internal traffic within the compute layer and accepts traffic from the public security group.
* **Database Security Group:** Strictly limits access to database ports (e.g., MySQL, PostgreSQL), allowing connections solely from the compute security group. This enforces a principle of "deny by default."

### 5. Cost-Optimized VPC Endpoints
To optimize costs and improve performance, VPC endpoints are utilized for high-volume AWS services, bypassing the NAT Gateway:
* **S3 Gateway Endpoint:** Provides free, direct access to Amazon S3 for data lake operations.
* **DynamoDB Gateway Endpoint:** Facilitates free, direct connectivity to Amazon DynamoDB.
* **Secrets Manager Interface Endpoint:** Enables secure, encrypted access to database credentials from the private compute subnet.

## Conclusion
This network setup establishes a robust and defense-in-depth architecture. By properly segmenting subnets, implementing strict security groups, and utilizing cost-effective VPC endpoints, the platform is secured against external threats while maintaining high availability and cost efficiency.
