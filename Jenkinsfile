pipeline {
    agent any

    environment {
        AWS_REGION     = 'ap-south-1'
        ECR_REPO_NAME  = 'ecs-fargate-cicd-app'
        ECS_CLUSTER    = 'ecs-fargate-cicd-app-cluster'
        ECS_SERVICE    = 'ecs-fargate-cicd-app-service'
        IMAGE_TAG      = "${BUILD_NUMBER}"
    }

    stages {
        stage('Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh "docker build -t ${ECR_REPO_NAME}:${IMAGE_TAG} ."
            }
        }

        stage('Push to Amazon ECR') {
            steps {
                script {
                    def accountId = sh(script: "aws sts get-caller-identity --query Account --output text", returnStdout: true).trim()
                    def ecrUrl = "${accountId}.dkr.ecr.${AWS_REGION}.amazonaws.com"
                    sh """
                        aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin ${ecrUrl}
                        docker tag ${ECR_REPO_NAME}:${IMAGE_TAG} ${ecrUrl}/${ECR_REPO_NAME}:${IMAGE_TAG}
                        docker tag ${ECR_REPO_NAME}:${IMAGE_TAG} ${ecrUrl}/${ECR_REPO_NAME}:latest
                        docker push ${ecrUrl}/${ECR_REPO_NAME}:${IMAGE_TAG}
                        docker push ${ecrUrl}/${ECR_REPO_NAME}:latest
                    """
                }
            }
        }

        stage('Deploy to AWS ECS (Fargate)') {
            steps {
                sh """
                    aws ecs update-service --cluster ${ECS_CLUSTER} --service ${ECS_SERVICE} --force-new-deployment --region ${AWS_REGION}
                """
            }
        }
    }

    post {
        success {
            echo 'Pipeline successful! App is deploying to AWS ECS Fargate.'
        }
        failure {
            echo 'Pipeline failed! Check logs above.'
        }
    }
}