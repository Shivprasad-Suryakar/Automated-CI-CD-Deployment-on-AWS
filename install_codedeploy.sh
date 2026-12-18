#!/bin/bash
set -e

REGION="us-east-1"

echo "1. Updating packages and installing dependencies..."
sudo apt-get update -y
sudo apt-get install -y ruby-full wget

echo "2. Downloading CodeDeploy agent installer for ${REGION}..."
cd /home/ubuntu
wget https://aws-codedeploy-${REGION}.s3.${REGION}.amazonaws.com/latest/install

echo "3. Making installer executable and installing..."
chmod +x ./install
sudo ./install auto

echo "4. Starting and enabling CodeDeploy agent..."
sudo systemctl start codedeploy-agent
sudo systemctl enable codedeploy-agent

echo "5. Checking CodeDeploy agent status..."
sudo systemctl status codedeploy-agent --no-pager

echo "Done! CodeDeploy agent is installed and running."
