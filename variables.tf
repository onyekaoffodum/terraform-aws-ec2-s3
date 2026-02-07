variable "ec2_instance" {
    type = map(object ({
        ami_id = string
        instance_type = string
        availability_zone = string
        tags = map(string)
    })) 
      default = {
    amazon_linux = {
      ami_id            = "ami-07ff62358b87c7116"
      instance_type     = "t2.medium"
      availability_zone = "us-east-1a"
      tags = {
        Name = "Amazon_Linux_Server"
        Env  = "Dev"
      }
    }
    ubuntu = {
      ami_id            = "ami-0c398cb65a93047f2"
      instance_type     = "t2.micro"
      availability_zone = "us-east-1b"
      tags = {
        Name = "Ubuntu_Server"
      }
    }
  }
} 
variable "s3_bucket_count" {
    type = number
    default = 1
}
variable "tags" {
    type = map(string)
    default= {
        "ProjectName" = "Jumia"
        "MaintainedBy" = "Terraform"
    }
    description = "tags for the resources"
}