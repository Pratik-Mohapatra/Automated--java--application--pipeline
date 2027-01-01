# Automated CI/CD Pipeline for Java Application

An end-to-end automated CI/CD pipeline integrating **GitHub**, **Jenkins**, **Apache Maven**, **Docker**, **Docker Hub**, and **AWS EC2**.

## Architecture Workflow
1. **Code Commit & Webhook:** Pushing code to GitHub triggers a Jenkins pipeline job via webhook.
2. **Build & Test:** Jenkins uses Apache Maven (`pom.xml`) to compile the Java 17 source code, run JUnit 5 tests, and package the executable JAR.
3. **Containerization:** Jenkins builds a lightweight JRE Docker image using the custom `Dockerfile` and tags it with the Jenkins build number.
4. **Registry Push:** The image is pushed to Docker Hub using Jenkins credentials.
5. **AWS EC2 Deployment:** Jenkins connects to the target AWS EC2 instance over SSH and runs `scripts/deploy.sh` to pull the new image and restart the container on port `8080`.

## Prerequisites
- Jenkins server with **Maven**, **Docker Pipeline**, and **SSH Agent** plugins installed.
- Jenkins Credentials configured:
  - `dockerhub-credentials-id` (Username with password for Docker Hub)
  - `ec2-ssh-key-id` (SSH Username with private key for AWS EC2)
- AWS EC2 instance (Ubuntu) with Docker installed and inbound security group rule allowing TCP port `8080`.
