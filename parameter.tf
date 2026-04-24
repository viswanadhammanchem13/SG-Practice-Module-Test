resource "aws_ssm_parameter" "sg-id" {
  name  = "/${var.project}/${var.environment}/${var.sg-name}-sgid"
  type  = "String"
  value = module.security_group.sg_id   
}