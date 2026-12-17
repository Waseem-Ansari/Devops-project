
resource "aws_cloudwatch_log_group" "application" {
  name              = "/remote-devops-flagship/application"
  retention_in_days = 7

  tags = {
    Project     = "remote-devops-flagship"
    Environment = "dev"
  }
}

resource "aws_cloudwatch_log_group" "system" {
  name              = "/remote-devops-flagship/system"
  retention_in_days = 7

  tags = {
    Project     = "remote-devops-flagship"
    Environment = "dev"
  }
}
