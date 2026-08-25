resource "aws_iam_user" "lb3" {
  name = "test"
}
resource "aws_key_pair" "deployer" {
  key_name   = "deployer-key"
  public_key = file("~/.ssh/id_rsa.pub")
    }

resource "aws_s3_bucket" "example" {
  bucket = "guldasta-bucket"
}
resource "aws_s3_object" "object" {
  bucket = aws_s3_bucket.example.id
  key    = "provider.tf"
  source = "provider.tf"
}