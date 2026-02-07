# Terraform AWS EC2 & S3 Project

## Overview
This project demonstrates **Infrastructure as Code (IaC)** using **Terraform** to provision
AWS EC2 instances and S3 buckets in a structured, scalable, and environment-aware way.

The focus of this project is **Terraform fundamentals done correctly**, including:
- Strongly typed variables using `map(object)`
- Use of `for_each` and `count`
- Defaults vs overrides with `tfvars`
- Proper AWS provider configuration
- Real-world error handling (S3 global namespace)

---

## Architecture
- EC2 instances created using `for_each`
- EC2 configuration modeled using `map(object)`
- S3 buckets created using `count`
- Shared tags applied consistently across resources
- AWS authentication via a named CLI profile

---

## Variable Design (map(object))

This project uses **strongly-typed variables** to model infrastructure configuration.

### EC2 Instance Variable

EC2 instances are defined using a `map(object)` variable, allowing multiple instances
to be created dynamically while enforcing structure and type safety.

```hcl
variable "ec2_instance" {
  type = map(object({
    ami_id            = string
    instance_type     = string
    availability_zone = string
    tags              = map(string)
  }))
}
```
## Handling Globally Unique S3 Bucket Names

AWS S3 bucket names are globally unique across all AWS accounts.
Using predictable bucket names can result in BucketAlreadyExists errors.

To avoid this, the project uses Terraform’s random_id resource.

Random ID Resource
```bash
resource "random_id" "bucket" {
  byte_length = 4
}
```
### This resource:

- Generates a random value once
- Stores it in Terraform state
- Reuses the same value on future applies

### S3 Bucket Configuration
```bash
resource "aws_s3_bucket" "test" {
  count  = var.s3_bucket_count
  bucket = "terraform-${random_id.bucket.hex}-${count.index}"

  tags = merge(var.tags, {
    Name = "My_bucket-${count.index}"
  })
}
```
### Why .hex?

- Hexadecimal format uses only lowercase letters and numbers
- Fully compliant with S3 naming rules
- Ideal for globally unique resource names

### Example bucket name:
```bash
terraform-a3f92c1e-0
```

## Defaults vs Environment Overrides

`variables.tf` defines variable types and default values

`dev.tfvars` overrides defaults for the development environment

If no tfvars file is provided, Terraform uses the defaults defined in `variables.tf`.

## Configuring AWS CLI Named Profile

This project uses a named AWS CLI profile for authentication instead of hardcoding
credentials in Terraform.

### Prerequisites

- AWS CLI installed
- An AWS account
- An IAM user with permissions for EC2 and S3

#### Step 1: Create an IAM User

Create an IAM user in AWS with programmatic access and attach the required policies
(for learning purposes, AmazonEC2FullAccess and AmazonS3FullAccess are sufficient).

Save the following credentials:

- Access Key ID
- Secret Access Key

#### Step 2: Configure the AWS CLI Profile

Run the following command:
```bash
aws configure --profile terraform
```

Enter the prompted values:
```bash
AWS Access Key ID [None]: <your-access-key-id>
AWS Secret Access Key [None]: <your-secret-access-key>
Default region name [None]: <regionname>
Default output format [None]: json
```

This creates a named profile called terraform.

#### Step 3: Verify the Profile

Confirm the profile exists:
```bash
aws configure list-profiles
```

Expected output:
```bash
default
terraform
```

Verify authentication:
```bash
aws sts get-caller-identity --profile terraform
```

If successful, AWS will return your account and identity information.

#### Step 4: Using the Profile with Terraform

Provider Configuration

provider "aws" {
  region  = "us-east-1"
  profile = "terraform"
}


Note: Credentials are resolved from the local AWS CLI configuration and are not stored in the repository.


## Usage
Initialize Terraform
```bash
terraform init
```

Validate Configuration
```bash
terraform validate
```

Plan
```bash
terraform plan -var-file="dev.tfvars"
```

Apply
```bash
terraform apply -var-file="dev.tfvars"
```

Destroy
```bash
terraform destroy -var-file="dev.tfvars"
```

## Key Learnings

- Designing scalable Terraform variables using map(object)

- Using for_each vs count

- Terraform variable precedence and defaults

- AWS provider authentication using profiles

- Handling S3 global namespace constraints

- Understanding Terraform state and resource lifecycle
