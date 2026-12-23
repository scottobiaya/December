resource "aws_key_pair" "deployer" {
  key_name   = "deployer-key"
  public_key = file("~/.ssh/aws-lab-2.pub")
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "example" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.small"
  subnet_id = aws_subnet.main.id
  iam_instance_profile = aws_iam_instance_profile.test_profile.name
  vpc_security_group_ids = [aws_security_group.instance_sg.id]
  key_name = aws_key_pair.deployer.key_name

  user_data_replace_on_change = true
   user_data = <<-EOF
    #!/bin/bash
    set -eux

    snap install amazon-ssm-agent --classic

    snap start amazon-ssm-agent

    snap services amazon-ssm-agent
  EOF
  tags = {
    Name = "My-project"
  }
}