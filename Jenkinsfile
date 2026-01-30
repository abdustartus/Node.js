pipeline {
    agent any
    environment {
        AWS_ACCOUNT_ID = "533232489407"
        AWS_REGION     = "us-east-1"
        IMAGE_REPO     = "upgrad-node-app"
        IMAGE_TAG      = "latest"
        REPOSITORY_URI = "${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${IMAGE_REPO}"
        TARGET_SERVER_IP = "172.16.2.16"
    }
    stages {
        stage('Checkout') {
            steps {
                checkout scm 
            }
        }
        stage('Docker Build') {
            steps {
                sh "docker build -t ${REPOSITORY_URI}:${IMAGE_TAG} ."
            }
        }
        stage('Push to ECR') {
            steps {
                script {
                    sh "aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin ${REPOSITORY_URI}"
                    sh "docker push ${REPOSITORY_URI}:${IMAGE_TAG}"
                }
            }
        }

        // Subtask 3: Continuous Deployment
        stage('Deploy to App Host') {
            steps {
                // 1. Updated ID to apps-host-ssh
                sshagent(['apps-host-ssh']) {
                    sh """
                    # 2. Changed login to ubuntu@
                    ssh -o StrictHostKeyChecking=no ubuntu@${TARGET_SERVER_IP} "
                        # 3. Added sudo to all docker commands
                        aws ecr get-login-password --region ${AWS_REGION} | sudo docker login --username AWS --password-stdin ${REPOSITORY_URI}
                        
                        sudo docker pull ${REPOSITORY_URI}:${IMAGE_TAG}
                        
                        # Stop and remove the old container
                        sudo docker stop node-app-local || true
                        sudo docker rm node-app-local || true
                        
                        # Run the new container
                        sudo docker run -d -p 8080:8081 --name node-app-local ${REPOSITORY_URI}:${IMAGE_TAG}
                    "
                    """
                }
            }
        }
    }
}
