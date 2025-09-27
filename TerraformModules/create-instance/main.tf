terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

locals {
  taskParams = jsondecode(file("./../../variables.json"))
}

locals {
    instanceType = local.taskParams.instanceType
    region       = local.taskParams.region
    ami          = local.taskParams.amiId
}

provider "aws" {
  region = local.region
}

resource "aws_instance" "Pravin-test" {
  ami           = local.ami
  instance_type = local.instanceType
  tags = {
    Name = local.taskParams.tags.Name
  }
}