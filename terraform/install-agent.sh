
#!/bin/bash
set -eux

apt-get update -y

snap list amazon-ssm-agent || snap install amazon-ssm-agent --classic
systemctl enable --now snap.amazon-ssm-agent.amazon-ssm-agent.service

snap list aws-cli || snap install aws-cli --classic

apt-get install -y docker.io
systemctl enable --now docker

usermod -aG docker ubuntu

mkdir -p /home/ubuntu/jenkins
chown -R ubuntu:ubuntu /home/ubuntu/jenkins

echo "Installed prerequisites successfully"
