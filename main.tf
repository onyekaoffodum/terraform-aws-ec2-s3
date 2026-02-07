resource "aws_instance" "webserver" {
    for_each = var.ec2_instance
    ami = each.value.ami_id
    instance_type = each.value.instance_type
    availability_zone = each.value.availability_zone
    tags = merge(var.tags, each.value.tags)
}
resource "aws_s3_bucket" "test" {
    count = var.s3_bucket_count
    bucket = "terraform-${random_id.bucket.hex}-${count.index}"
    tags = merge(var.tags, {
    "Name" = "My_bucket - ${count.index}"
})
}
resource "random_id" "bucket" {
    byte_length = 5
}