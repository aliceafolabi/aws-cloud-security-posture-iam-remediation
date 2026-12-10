# Deliberately weak for the lab: the permission policy allows every S3 action
# on every resource. This is the "before" state for threat T2 and objective O4.

data "aws_caller_identity" "current" {}

resource "aws_iam_role" "lab_overbroad" {
  name = "lab-overbroad-s3-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "lab_overbroad" {
  name = "lab-overbroad-s3-policy"
  role = aws_iam_role.lab_overbroad.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "s3:*"
      Resource = "*"
    }]
  })
}