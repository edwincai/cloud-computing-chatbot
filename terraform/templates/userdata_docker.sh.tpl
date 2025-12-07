#!/bin/bash
set -xe

# ---- System update & tools ----
yum update -y
amazon-linux-extras install docker -y || yum install -y docker
yum install -y git

systemctl enable docker
systemctl start docker

# Allow ec2-user to run docker
usermod -aG docker ec2-user || true

# ---- App setup ----
APP_DIR="/opt/chatbot-app"
REPO_URL="${github_repo_url}"
BRANCH_NAME="feature/docker-ci-cd"   # IMPORTANT: branch that has the Dockerfile

rm -rf "$APP_DIR"
mkdir -p "$APP_DIR"

# Clone your GitHub repo (your fork) and checkout the Docker branch
git clone "$REPO_URL" "$APP_DIR"

cd "$APP_DIR"

# Checkout the branch that contains the Dockerfile
git checkout "$BRANCH_NAME"

# Build Docker image from the Dockerfile in repo root
docker build -t chatbot-app .

# Stop old container if running
docker rm -f chatbot-app || true

# Run container on host port 8080
docker run -d \
  --name chatbot-app \
  -p 8080:8080 \
  chatbot-app
