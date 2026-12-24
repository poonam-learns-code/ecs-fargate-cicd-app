# End-to-End AWS ECS Fargate CI/CD Pipeline

An automated, production-style CI/CD pipeline that builds a containerized Node.js application, checks code quality with **SonarCloud**, provisions AWS infrastructure using **Terraform**, pushes Docker images to **Amazon ECR**, and deploys seamlessly to **AWS ECS Fargate** behind an **Application Load Balancer (ALB)** using **Jenkins**.

## Architecture Overview

Developer Push (GitHub)
  -> Jenkins CI/CD (on EC2 with IAM Role)
       1. Checkout Code (GitHub)
       2. Code Quality (SonarCloud)
       3. Build Docker Image
       4. Push Image to Amazon ECR
       5. Force New Deployment to AWS ECS (Fargate)
  -> Application Load Balancer (ALB) -> Live API (/ & /health)
  
  ## Live Demo
* **Live API (Free Mirror on Render):** [https://ecs-fargate-cicd-app.onrender.com](https://ecs-fargate-cicd-app.onrender.com)
* **Health Check Endpoint:** [https://ecs-fargate-cicd-app.onrender.com/health](https://ecs-fargate-cicd-app.onrender.com/health)

> **Note:** The AWS ECS Fargate infrastructure (ECS Cluster, Service, ALB, ECR, IAM, Security Groups) was provisioned and destroyed via Terraform (`terraform destroy`) for cost optimization. The Dockerized Node.js API is mirrored on Render's free tier for live interview demos.

## Tech Stack
* **Cloud:** AWS (ECS Fargate, ECR, ALB, VPC, IAM, EC2)
* **Infrastructure as Code (IaC):** Terraform
* **CI/CD:** Jenkins (running on Ubuntu EC2 with IAM Instance Profile)
* **Containerization:** Docker
* **Code Quality:** SonarCloud
* **Application:** Node.js (`server.js`)

## Infrastructure Outputs (Terraform)
* **ALB DNS Name:** `ecs-fargate-cicd-alb-1834409234.ap-south-1.elb.amazonaws.com`
* **ECR Repository:** `163831898541.dkr.ecr.ap-south-1.amazonaws.com/ecs-fargate-cicd-app`
* **ECS Cluster:** `ecs-fargate-cicd-app-cluster`
* **ECS Service:** `ecs-fargate-cicd-app-service`

## Live Verification Output
* **Main Endpoint (`/`):** `{"status":"success","message":"Welcome to the End-to-End AWS ECS Fargate CI/CD App!","version":"1.0.0"}`
* **Health Check (`/health`):** `{"status":"UP"}`

## Screenshots

### 1. Jenkins Dashboard
![Jenkins Dashboard](Screenshot/01-jenkins-dashboard.png)

### 2. SonarCloud Code Quality Analysis
![SonarCloud Analysis](Screenshot/02-sonarcloud-analysis.png)

### 3. Jenkins CI/CD Pipeline Success (Build #1)
![Jenkins Pipeline Success](Screenshot/03-jenkins-pipeline-success.png)

### 4. Live Application Output (`/`)
![Live ECS Fargate App](Screenshot/04-ecs-live-app.png)

### 5. Health Check Endpoint (`/health`)
![Health Check Output](Screenshot/05-health-check.png)

## Cleanup (Cost Control)
```bash
cd terraform
terraform destroy -auto-approve
```
Also remove any temporary `AdministratorAccess` policy from `jenkins-ecs-deploy-role` and stop the Jenkins EC2 instance.
