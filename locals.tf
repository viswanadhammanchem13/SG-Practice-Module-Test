locals {
  vpc-id = data.aws_ssm_parameter.vpc-id.value
  sg_id = module.security_group.sg_id
  ami_id = data.aws_ami.joindevops.id
  public_subnet = split(",", data.aws_ssm_parameter.public_subnet.value)[0] #SSM parameter contains 2 values it will confuse which one to take using split function telling take first value.
  common_tags = {
      Project = var.project
      Environment = var.environment
      Terraform = "true"
   }
}