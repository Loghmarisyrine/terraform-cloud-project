mock_provider "aws" {}

variables {
  name_prefix           = "test-dev"
  private_subnet_ids    = ["subnet-11111111", "subnet-22222222"]
  app_sg_id             = "sg-12345678"
  instance_profile_name = "LabInstanceProfile"
  target_group_arn      = "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/test/1234567890123456"
}

run "capacite_par_defaut" {
  command = plan

  assert {
    condition     = aws_autoscaling_group.app.min_size == 2 && aws_autoscaling_group.app.max_size == 4
    error_message = "L'ASG doit etre dimensionne de 2 a 4 instances."
  }
}

run "imdsv2_obligatoire" {
  command = plan

  assert {
    condition     = aws_launch_template.app.metadata_options[0].http_tokens == "required"
    error_message = "IMDSv2 doit etre obligatoire."
  }
}

run "refuse_moins_de_deux_instances" {
  command = plan

  variables {
    min_size = 1
  }

  expect_failures = [var.min_size]
}
