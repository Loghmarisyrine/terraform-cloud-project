mock_provider "aws" {}

variables {
  name_prefix       = "test-dev"
  vpc_id            = "vpc-12345678"
  public_subnet_ids = ["subnet-11111111", "subnet-22222222"]
  alb_sg_id         = "sg-12345678"
}

run "alb_public_en_http_sur_le_port_80" {
  command = plan

  assert {
    condition     = aws_lb.this.internal == false && aws_lb.this.load_balancer_type == "application"
    error_message = "L'ALB doit etre de type application et public."
  }

  assert {
    condition     = aws_lb_listener.http.port == 80
    error_message = "L'ecouteur doit ecouter sur le port 80."
  }

  assert {
    condition     = aws_lb_target_group.app.health_check[0].path == "/"
    error_message = "Le health check doit viser /."
  }
}