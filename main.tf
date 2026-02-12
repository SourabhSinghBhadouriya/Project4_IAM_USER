provider "aws" {
  region = var.aws_region
}

# Task 1: Create IAM User

resource "aws_iam_user" "s3_user" {

  name = var.iam_user_name

  tags = {

    Project = "DevInfra_Capstone_Project_P1"

  }

}

# Task 2: Attach S3 Read Policy (referencing the variable)

resource "aws_iam_user_policy_attachment" "s3_read_attachment" {

  user       = aws_iam_user.s3_user.name

  policy_arn = var.s3_read_policy_arn

}
