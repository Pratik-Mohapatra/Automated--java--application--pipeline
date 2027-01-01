# Automated CI/CD Pipeline for Java Application

An end-to-end automated CI/CD pipeline for a Java 17 HTTP server using **GitHub**, **Jenkins**, **Apache Maven**, **JUnit 5**, **Docker**, **Docker Hub**, and **AWS EC2**.

## Tech Stack
- **Language & Build:** Java 17, Apache Maven, JUnit 5
- **CI/CD:** GitHub, Jenkins (`Jenkinsfile`)
- **Containerization:** Docker (`eclipse-temurin:17-jre-alpine`), Docker Hub
- **Deployment:** AWS EC2 (Ubuntu), Bash (`deploy.sh`)

## Directory Structure
```text
.
├── Dockerfile
├── Jenkinsfile
├── pom.xml
├── README.md
├── scripts/
│   └── deploy.sh
└── src/
    ├── main/
    │   └── java/
    │       └── com/pratik/app/
    │           └── App.java
    └── test/
        └── java/
            └── com/pratik/app/
                └── AppTest.java
