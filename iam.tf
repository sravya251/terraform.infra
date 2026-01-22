resource "aws_iam_role" "jen_ans" {
  name = "jenk-ansi-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRole"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_policy" "jen_ans_policy" {
  name = "jen-ans-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["s3:*", "rds:*", "ec2:Describe*"]
      Resource = "*"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "attach" {
  role       = aws_iam_role.jen_ans.name
  policy_arn = aws_iam_policy.jen_ans_policy.arn
}
