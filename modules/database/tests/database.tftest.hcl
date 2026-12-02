mock_provider "aws" {}

variables {
  name_prefix           = "test-dev"
  private_db_subnet_ids = ["subnet-11111111", "subnet-22222222"]
  db_sg_id              = "sg-12345678"
  db_password           = "MotDePasse-Test-123"
}

run "base_privee_et_chiffree" {
  command = plan

  assert {
    condition     = aws_db_instance.this.publicly_accessible == false
    error_message = "La base ne doit pas etre accessible publiquement."
  }

  assert {
    condition     = aws_db_instance.this.storage_encrypted == true
    error_message = "Le stockage de la base doit etre chiffre."
  }
}

run "refuse_mot_de_passe_court" {
  command = plan

  variables {
    db_password = "court"
  }

  expect_failures = [var.db_password]
}

run "refuse_un_seul_sous_reseau" {
  command = plan

  variables {
    private_db_subnet_ids = ["subnet-11111111"]
  }

  expect_failures = [var.private_db_subnet_ids]
}
