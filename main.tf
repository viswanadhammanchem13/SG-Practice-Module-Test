module "security_group" {
  source = "../SG-Practice"
  project = var.project
  environment = var.environment
  sg-name = var.sg-name
  sg-description = var.sg-description
  vpc-id = local.vpc-id
}