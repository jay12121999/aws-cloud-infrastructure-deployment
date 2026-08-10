locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

data "aws_ssm_parameter" "amazon_linux_2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_instance" "web" {
  ami                    = data.aws_ssm_parameter.amazon_linux_2023.value
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]

  iam_instance_profile = var.iam_instance_profile_name

  associate_public_ip_address = true

  user_data = <<-EOF
  #!/bin/bash
  set -e

  dnf install -y nginx

  cat > /usr/share/nginx/html/index.html <<'HTML'
  ${file("${path.module}/web/index.html")}
  HTML

  systemctl enable nginx
  systemctl restart nginx
EOF

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    encrypted   = true
    volume_type = "gp3"
    volume_size = 8
  }

  tags = {
    Name = "${local.name_prefix}-web"
    Tier = "Web"
  }
}