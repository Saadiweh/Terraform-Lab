data "aws_ami" "aws_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"                         # filter is used to filter the data based on the name and it is used to find the latest ami
    values = ["amzn2-ami-hvm-*-x86_64-gp2"] # the value is the name of the ami which is amazon linux 2
  }
  filter {
    name   = "virtualization-type" # filter is used to filter the data based on the virtualization type and it is used to find the latest ami
    values = ["hvm"]               # the value is the virtualization type which is hvm 
  }
}
