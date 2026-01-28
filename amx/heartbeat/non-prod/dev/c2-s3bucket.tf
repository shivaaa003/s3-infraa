resource "random_string" "random" {
  length           = 6
  special          = false 
  upper            = false
  
}

resource "aws_s3_bucket" "demo-bucket" {
  bucket = "demodevops-${random_string.random.result}"

  tags = {
    Name        = "DemoDevOpsBucket"
    Environment = "Dev"
  }
}