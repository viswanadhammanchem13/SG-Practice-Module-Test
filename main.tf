module "security_group" {
  source = "git::https://github.com/viswanadhammanchem13/SG-Practice.git?ref=main"
  project = var.project
  environment = var.environment
  sg-name = var.sg-name
  sg-description = var.sg-description
  vpc-id = local.vpc-id
}

resource "aws_security_group_rule" "sg_rule" {
  type              = "ingress"
  from_port         =22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = local.sg_id
}

resource "aws_instance" "bastion" {
  ami     = local.ami_id
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.sg_id]
  subnet_id = local.public_subnet
  

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-bastion"
    }
  )
}