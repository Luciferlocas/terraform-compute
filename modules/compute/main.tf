resource "aws_instance" "app" {
  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = var.instance_type

  associate_public_ip_address = true
  vpc_security_group_ids      = [var.security_group_id]

  user_data = <<-EOF
              #!/bin/bash

              apt-get update -y
              apt-get upgrade -y

              apt-get install -y curl git

              curl -fsSL https://deb.nodesource.com/setup_lts.x | bash -
              apt-get install -y nodejs

              npm install -g pnpm
              npm install -g pm2

              cd /home/ubuntu
              git clone ${var.repo_url} app

              cd app
              pnpm install
              pnpm build

              pm2 start pnpm --name "app" -- start

              pm2 save
              pm2 startup systemd -u ubuntu --hp /home/ubuntu
              EOF

  tags = {
    Name = "app-instance"
  }
}