provider "aws" {
  region = "eu-north-1"
}

# 1. IAM User
resource "aws_iam_user" "this" {
  name = var.user_name
}

# 2. IAM Role with Trust Relationship
resource "aws_iam_role" "this" {
  name = var.role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = var.trust_principal
        Action   = "sts:AssumeRole"
      }
    ]
  })
}

# 3. IAM Policy
resource "aws_iam_policy" "this" {
  name        = var.policy_name
  description = var.policy_description
  policy = jsonencode(var.policy_json)
}

# 4. Attach Policy to Role
resource "aws_iam_role_policy_attachment" "attach_role" {
  role       = aws_iam_role.this.name
  policy_arn = aws_iam_policy.this.arn
}

# 5. Attach Policy to User
resource "aws_iam_user_policy_attachment" "attach_user" {
  user       = aws_iam_user.this.name
  policy_arn = aws_iam_policy.this.arn
}