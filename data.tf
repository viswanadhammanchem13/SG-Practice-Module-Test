data "aws_ssm_parameter" "vpc-id" {
  name = "/${var.project}/${var.environment}/vpc-id"
}

