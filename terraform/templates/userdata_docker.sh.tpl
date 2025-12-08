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

rm -rf "$APP_DIR"
mkdir -p "$APP_DIR"

# Clone your GitHub repo (your fork)
git clone "${github_repo_url}" "$APP_DIR"

cd "$APP_DIR"

# IMPORTANT: check out the branch that has the Dockerfile + CI/CD changes
git checkout feature/docker-ci-cd || true

# Optional: debug - list files so we can see Dockerfile is there
ls -la

# Build Docker image from the Dockerfile in repo root
docker build -t chatbot-app .

# Stop old container if running
docker rm -f chatbot-app || true

# Run container on host port 8080
docker run -d \
  --name chatbot-app \
  -p 8080:8080 \
  chatbot-app
