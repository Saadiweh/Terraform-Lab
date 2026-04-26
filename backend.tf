terraform {
  backend "s3" {
    bucket         = "saadiz-terraform-state-bucket"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    use_lockfile   = true
    dynamodb_table = "terraform-state-lock"
    profile        = "TerraSaadi"
    encrypt        = true
  }
}
resource "aws_s3_bucket" "saadiz-terraform-state-bucket" {
  bucket = "saadiz-terraform-state-bucket"
  tags = {
    Name = "saadiz-Terraform-State-Bucket"
  }
}
resource "aws_dynamodb_table" "terraform-state-lock" {
  name         = "terraform-state-lock"
  hash_key     = "LockID"          # hash key is used to lock the state file in case of multiple users are using the state file at the same time 
  billing_mode = "PAY_PER_REQUEST" #billing_mode is used to pay only for the requests that are made 
  attribute {                      # attribute is used to define the attributes of the table such as name, type, and if its a hash key and also for the locks
    name = "LockID"                # lock id is used to lock the state file in case of multiple users are using the state file at the same time 
    type = "S"                     # type is the data type of the attribute S is String N is Number and B is Binary
  }
}
