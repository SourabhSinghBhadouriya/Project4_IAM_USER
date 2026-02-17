provider "aws" {
  region = var.aws_region
}

resource "aws_iam_user" "s3_user" {

  name = var.iam_user_name

  tags = {

    Project = "DevInfra_Capstone_Project_P1"

  }

}

resource "aws_iam_user_policy_attachment" "s3_read_attachment" {

  user       = aws_iam_user.s3_user.name

  policy_arn = var.s3_read_policy_arn

}
