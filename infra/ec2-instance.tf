resource "aws_instance" "mern_backend" {
  ami                    = "ami-0d54604676873b4ec"  # Amazon Linux 2023 AMI ID
  instance_type          = "t2.micro"
  key_name               = "YOUR-KEYPAIR-NAME"      # <-- Apna Keypair name yaha dal
  vpc_security_group_ids = [aws_security_group.allow_http_ssh.id]

  user_data = <<-EOF
              #!/bin/bash
              sudo dnf update -y
              sudo dnf install -y git
              curl -fsSL https://rpm.nodesource.com/setup_18.x | bash -
              sudo dnf install -y nodejs
              git clone https://github.com/YOUR_GITHUB_USERNAME/mern-backend.git
              cd mern-backend
              npm install
              node index.js
              EOF

  tags = {
    Name = "MERN_Backend_EC2"
  }
}
