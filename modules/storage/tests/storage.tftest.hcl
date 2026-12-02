mock_provider "aws" {}

variables {
  bucket_name = "bucket-de-test"
}

run "bucket_versionne_chiffre_et_prive" {
  command = plan

  assert {
    condition     = aws_s3_bucket_versioning.this.versioning_configuration[0].status == "Enabled"
    error_message = "Le versioning doit etre active."
  }

  assert {
    condition     = aws_s3_bucket_public_access_block.this.block_public_acls == true && aws_s3_bucket_public_access_block.this.restrict_public_buckets == true
    error_message = "L'acces public doit etre bloque."
  }
}

run "refuse_une_duree_nulle" {
  command = plan

  variables {
    logs_expiration_days = 0
  }

  expect_failures = [var.logs_expiration_days]
}
