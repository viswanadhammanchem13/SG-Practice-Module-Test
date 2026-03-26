locals {
  vpc-id = data.aws_ssm_parameter.vpc-id.value
}