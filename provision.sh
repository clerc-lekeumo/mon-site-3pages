#!/usr/bin/env bash
set -e

# Variables
PROJECT_DIR="/home/vagrant/projet"
JENKINS_VOLUME="/var/jenkins_home"
JENKINS_CONTAINER_NAME="jenkins"
JENKINS_IMAGE="jenkins/jenkins:lts-jdk17"

# Update
apt-get update -y
apt-get upgrade -y

# Install dependencies
apt-get install -y ca-certificates curl gnupg lsb-release git

# Install Docker (official method)
mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null

apt-get update -y
apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Add vagrant user to docker group
usermod -aG docker vagrant

# Create Jenkins data volume directory on guest (so data persists across vagrant reloads)
mkdir -p ${JENKINS_VOLUME}
chown -R 1000:1000 ${JENKINS_VOLUME} || true

# Pull Jenkins image
docker pull ${JENKINS_IMAGE}

# If a previous Jenkins container exists, remove it
if docker ps -a --format '{{.Names}}' | grep -Eq "^${JENKINS_CONTAINER_NAME}\$"; then
  docker rm -f ${JENKINS_CONTAINER_NAME} || true
fi

# Run Jenkins container (expose 8080 & 50000)
docker run -d --name ${JENKINS_CONTAINER_NAME} \
  -p 8080:8080 -p 50000:50000 \
  -v ${JENKINS_VOLUME}:/var/jenkins_home \
  -v /var/run/docker.sock:/var/run/docker.sock \
  ${JENKINS_IMAGE}

# Give permissions and a moment for Jenkins to start
sleep 10

# Ensure project directory exists
if [ ! -d "${PROJECT_DIR}" ]; then
  mkdir -p "${PROJECT_DIR}"
  chown -R vagrant:vagrant "${PROJECT_DIR}"
fi

echo "Provisioning terminé."
