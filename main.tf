resource "aws_instance" "EC2-Test" {
  ami           = data.aws_ami.aws_linux.id # Amazon Linux 2 AMI (HVM), SSD Volume Type - Free Tier eligible
  instance_type = "t2.micro"                # t2.micro is eligible for the free tier
  tags = {
    Name        = var.Name
    Cost-Center = var.Cost-Center # the Cost-Center is used to track the cost of the instance.
    Admin_group = var.Admin_group # the Admin_group is used to track the admin group of the instance.
    Environment = var.Environment # the Environment is used to track the environment of the instance.
    Team        = var.Team        # the Team is used to track the team of the instance.

  }
}



