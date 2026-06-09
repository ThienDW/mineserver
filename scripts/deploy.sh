#!/bin/bash

export ANSIBLE_HOST_KEY_CHECKING=False
export GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=accept-new"
export ANSIBLE_SSH_ARGS="-o StrictHostKeyChecking=accept-new"

set -e

echo "Starting deployment..."

cd terraform

echo "Running Terraform via Windows shell..."

cmd.exe /c "terraform init -input=false"
cmd.exe /c "terraform apply -auto-approve"

IP=$(cmd.exe /c "terraform output -raw public_ip")
IP=$(echo "$IP" | tr -d '\r\n')

echo "Minecraft server IP: $IP"

cd ../ansible

echo "[minecraft]" > inventory.ini
echo "$IP ansible_user=ec2-user" >> inventory.ini


mkdir -p ssh

cat > ssh/config <<EOF
Host minecraft
    HostName $IP
    User ec2-user
    IdentityFile C:/Users/haben/.ssh/minekey3.pem
    StrictHostKeyChecking accept-new
EOF


ANSIBLE_SSH_ARGS="" ansible-playbook -i inventory.ini playbook.yml

echo "DONE: Minecraft server running at $IP:25565"