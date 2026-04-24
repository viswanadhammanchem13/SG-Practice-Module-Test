data "aws_ssm_parameter" "vpc-id" {
  name = "/${var.project}/${var.environment}/vpc-id"
}

data "aws_ami" "joindevops" {
    owners = [973714476881]
    most_recent = true
    filter {
        name =  "name"
        values = ["Redhat-9-DevOps-Practice"]
    }

    filter {
    name   = "image-id"
    values = ["ami-0220d79f3f480ecf5"]
  }
}

output "ami_id" {
    value = data.aws_ami.joindevops.id
    # value = data.aws_ami.joindevops.id
}


data "aws_ssm_parameter" "public_subnet"{  
  name = "/${var.project}/${var.environment}/public-subnet"
}


output "public_subnet" {
    value = data.aws_ssm_parameter.public_subnet
     sensitive = true
    # value = data.aws_ami.joindevops.id
}



