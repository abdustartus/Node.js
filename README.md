This repository contains a containerized Node.js application integrated with a professional **Jenkins Blue Ocean** pipeline. It demonstrates a complete automated lifecycle: from source code commit to a live production environment on AWS.

## 🛠️ Technology Stack

* **Runtime**: Node.js
* **Containerization**: Docker
* **CI/CD**: Jenkins (Declarative Pipeline)
* **Artifacts**: Amazon ECR (Elastic Container Registry)
* **Cloud**: AWS EC2 & Application Load Balancer

## 🏗️ The Jenkins Pipeline Lifecycle

The `Jenkinsfile` in this repository automates the following stages:

1. **Preparation**: Environment variables are initialized for AWS Region and ECR URI.
2. **Source Control**: Pulls the latest code from this GitHub repository.
3. **Docker Build**: Builds a lightweight production image of the Node.js app.
4. **Security & Push**: Authenticates with **Amazon ECR** and pushes the versioned image.
5. **Blue/Green Style Deployment**:
* SSHs into the **App-Host** using `apps-host-ssh` credentials.
* Pulls the fresh image from ECR.
* Gracefully stops and removes the old container.
* Launches the new container on port `8081`.


## 🚀 How to Deploy

### **Prerequisites**

* Infrastructure must be provisioned via the [Terraform Repo](https://github.com/abdustartus/Terraform-Code-Repository).
* Servers must be configured via the [Ansible Repo](https://www.google.com/search?q=https://github.com/abdustartus/Ansible-Code-Repository).

### **Execution**

1. Create a **Pipeline Project** in Jenkins.
2. Under **Pipeline Script from SCM**, paste this GitHub URL.
3. Add your AWS and SSH credentials to the Jenkins Credential Store.
4. Click **Build Now**.

## 🔗 Access the App

Once the pipeline shows all green stages, the application is accessible via the **AWS Load Balancer DNS**:
`http://<ALB-DNS-NAME>:8081`
