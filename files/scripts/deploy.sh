#!/bin/bash
set -e

DOCKER_IMAGE=$1
CONTAINER_NAME="java-cicd-app"

if [ -z "$DOCKER_IMAGE" ]; then
  echo "Usage: ./deploy.sh <dockerhub-username>/<image-name>:<tag>"
  exit 1
fi

echo "Pulling latest image: $DOCKER_IMAGE"
docker pull "$DOCKER_IMAGE"

echo "Stopping and removing existing container if running..."
if [ "$(docker ps -aq -f name=$CONTAINER_NAME)" ]; then
  docker stop "$CONTAINER_NAME" || true
  docker rm "$CONTAINER_NAME" || true
fi

echo "Starting new container on port 8080..."
docker run -d \
  --name "$CONTAINER_NAME" \
  --restart unless-stopped \
  -p 8080:8080 \
  "$DOCKER_IMAGE"

echo "Cleaning up dangling Docker images..."
docker image prune -f

echo "Deployment completed successfully!"
