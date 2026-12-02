mock_provider "aws" {}

variables {
  name_prefix = "test-dev"
  vpc_id      = "vpc-12345678"
}

run "ssh_desactive_par_defaut" {
  command = plan

  assert {
    condition     = length(aws_vpc_security_group_ingress_rule.app_admin_ssh) == 0
    error_message = "Aucune regle SSH ne doit exister par defaut."
  }
}

run "ssh_active_seulement_avec_admin_cidr" {
  command = plan

  variables {
    admin_cidr = "203.0.113.10/32"
  }

  assert {
    condition     = length(aws_vpc_security_group_ingress_rule.app_admin_ssh) == 1
    error_message = "La regle SSH doit exister quand admin_cidr est renseigne."
  }
}

run "base_accessible_depuis_le_sg_applicatif_uniquement" {
  command = plan

  assert {
    condition     = aws_vpc_security_group_ingress_rule.db_from_app.cidr_ipv4 == null
    error_message = "La base ne doit pas etre ouverte par plage d'adresses."
  }

  assert {
    condition     = aws_vpc_security_group_ingress_rule.db_from_app.from_port == 3306
    error_message = "Le port de la base doit etre 3306."
  }
}

run "instances_joignables_depuis_le_sg_de_l_alb_uniquement" {
  command = plan

  assert {
    condition     = aws_vpc_security_group_ingress_rule.app_from_alb.cidr_ipv4 == null
    error_message = "Les instances ne doivent pas etre ouvertes par plage d'adresses."
  }
}
