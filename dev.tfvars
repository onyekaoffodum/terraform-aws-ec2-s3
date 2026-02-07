ec2_instance = {
  amazon_linux = {
       ami_id = "ami-07ff62358b87c7116"
       instance_type = "t2.medium"
       availability_zone = "us-east-1a"
       tags = {
         "Name" = "amazon_linux_Server"
         "Env" = "Dev"
  }
}
ubuntu = {
      ami_id = "ami-0c398cb65a93047f2"
      instance_type = "t2.micro"
      availability_zone = "us-east-1b"
      tags = {
         "Name" = "Ubuntu_Server"
  }
}
}
s3_bucket_count = 2