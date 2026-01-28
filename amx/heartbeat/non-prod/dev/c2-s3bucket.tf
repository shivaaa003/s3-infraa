resource "random_string" "random" {
  length           = 6
  special          = false 
  upper            = false
  
}

resource "aws_s3_bucket" "demo-bucket" {
  bucket = "shiva-devops-${random_string.random.result}"

  tags = {
    Name        = "shiv-DevOpsBucket"
    Environment = "Dev"
  }
}
