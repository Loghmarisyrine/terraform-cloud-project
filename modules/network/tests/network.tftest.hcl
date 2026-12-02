mock_provider "aws" {}

variables {
  name_prefix              = "test-dev"
  vpc_cidr                 = "10.20.0.0/16"
  azs                      = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs      = ["10.20.1.0/24", "10.20.2.0/24"]
  private_app_subnet_cidrs = ["10.20.11.0/24", "10.20.12.0/24"]
  private_db_subnet_cidrs  = ["10.20.21.0/24", "10.20.22.0/24"]
}

run "six_sous_reseaux_sur_deux_zones" {
  command = plan

  assert {
    condition     = length(aws_subnet.public) == 2 && length(aws_subnet.private_app) == 2 && length(aws_subnet.private_db) == 2
    error_message = "Il faut 2 sous-reseaux publics, 2 applicatifs et 2 base de donnees."
  }
}

run "une_seule_nat_par_defaut" {
  command = plan

  assert {
    condition     = length(aws_nat_gateway.this) == 1
    error_message = "Une seule NAT Gateway attendue par defaut."
  }
}

run "une_nat_par_zone_en_prod" {
  command = plan

  variables {
    single_nat_gateway = false
  }

  assert {
    condition     = length(aws_nat_gateway.this) == 2
    error_message = "Une NAT Gateway par zone attendue."
  }
}

run "refuse_une_seule_zone" {
  command = plan

  variables {
    azs                      = ["us-east-1a"]
    public_subnet_cidrs      = ["10.20.1.0/24"]
    private_app_subnet_cidrs = ["10.20.11.0/24"]
    private_db_subnet_cidrs  = ["10.20.21.0/24"]
  }

  expect_failures = [var.azs]
}

run "refuse_cidr_invalide" {
  command = plan

  variables {
    vpc_cidr = "pas-un-cidr"
  }

  expect_failures = [var.vpc_cidr]
}
