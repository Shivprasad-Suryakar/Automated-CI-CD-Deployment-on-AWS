# 🚀 Automated CI/CD Pipeline on AWS

### Continuous Integration & Continuous Deployment Using AWS CodePipeline, CodeBuild & CodeDeploy

<p align="center">
  ☁️ AWS Cloud | ⚙️ DevOps | 🔄 CI/CD | 🐧 Linux
</p>

---

## 📌 Project Overview

This project demonstrates an automated **CI/CD (Continuous Integration and Continuous Deployment) pipeline** using AWS Developer Tools.

The pipeline takes application source code from **AWS CodeCommit**, builds the application using **AWS CodeBuild**, and automates deployment through **AWS CodeDeploy**.

The application is deployed to:
- 🪣 Amazon S3
- 🖥️ Ubuntu EC2 Instance running Nginx

The main goal is to reduce manual deployment efforts and understand how CI/CD automation works in a real-world AWS environment.

---

## 🎯 Project Objectives

- Implement an automated CI/CD pipeline using AWS.
- Understand continuous integration and continuous deployment.
- Automate application builds using AWS CodeBuild.
- Configure deployment using AWS CodeDeploy.
- Deploy a web application on Amazon S3 and EC2.
- Troubleshoot deployment and server configuration issues.

---

## 🏗️ Architecture Diagram

```mermaid
flowchart TD
    A[👨‍💻 Developer] --> B[📦 AWS CodeCommit]
    B --> C[🔄 AWS CodePipeline]
    C --> D[⚙️ AWS CodeBuild]
    D --> E[📋 Build Artifacts]
    E --> F[🚀 AWS CodeDeploy]
    F --> G[🖥️ Ubuntu EC2]
    G --> H[🌐 Nginx Web Server]
    F --> I[🪣 Amazon S3]
    H --> J[👥 End Users]
    I --> J
```

### 🔄 CI/CD Workflow

1. **Source:** Application files are stored in AWS CodeCommit.
2. **Pipeline:** AWS CodePipeline coordinates the deployment stages.
3. **Build:** AWS CodeBuild processes the source code using `buildspec.yml`.
4. **Artifacts:** Application files and deployment instructions are packaged.
5. **Deploy:** AWS CodeDeploy handles the deployment process.
6. **Hosting:** The web application is served through Nginx on EC2 and hosted on Amazon S3.

---

## 🛠️ Technologies & AWS Services

| Technology | Purpose |
|---|---|
| ☁️ AWS CodeCommit | Source code management |
| 🔄 AWS CodePipeline | CI/CD pipeline automation |
| ⚙️ AWS CodeBuild | Build automation |
| 🚀 AWS CodeDeploy | Application deployment |
| 🪣 Amazon S3 | Static website hosting / storage |
| 🖥️ Amazon EC2 | Application hosting |
| 🐧 Ubuntu Linux | Server operating system |
| 🌐 Nginx | Web server |
| 🔐 AWS IAM | Roles and permissions |
| 📄 YAML | Build and deployment configuration |

---

## 📂 Project Structure

```text
codepipeline/
│
├── 📁 scripts/
│   ├── install_nginx.sh
│   └── restart_nginx.sh
│
├── 📄 appspec.yml
├── 📄 buildspec.yml
└── 📄 index.html
└── 📄 install_codedeploy.sh
```

### 📄 Important Files

| File | Description |
|---|---|
| `index.html` | Main web application |
| `buildspec.yml` | Defines CodeBuild instructions |
| `appspec.yml` | Defines CodeDeploy deployment configuration |
| `install_nginx.sh` | Installs and configures Nginx |
| `restart_nginx.sh` | Restarts the Nginx service |
| `install_codedeploy.sh` | Deploy the Agent on a EC2 Instance |

---

## ⚙️ Implementation Steps

### 1️⃣ Create AWS CodeCommit Repository

- Open AWS CodeCommit.
- Create a repository named `codepipeline`.
- Add application source files.
- Upload `index.html`, `buildspec.yml`, `appspec.yml`, and deployment scripts.

### 2️⃣ Configure AWS CodeBuild

- Create a CodeBuild project named `codepipeline`.
- Select AWS CodeCommit as the source provider.
- Connect the `codepipeline` repository.
- Configure the build environment.
- Use `buildspec.yml` for build instructions.
- Run the build and verify its status.

### 3️⃣ Configure AWS CodeDeploy

- Create a CodeDeploy application.
- Configure the deployment group for the EC2 environment.
- Configure the EC2 instance and required IAM permissions.
- Use `appspec.yml` to define deployment lifecycle hooks.
- Verify the deployment status.


### CodeDeploy Agent Installation (`install_codedeploy.sh`)

This bash script automates installing, starting, and enabling the **AWS CodeDeploy Agent** on an Ubuntu EC2 instance (`us-east-1`).

- Installs required dependencies (`ruby-full` and `wget`)
- Downloads and installs the latest CodeDeploy agent for the target region
- Grants execute permissions and runs the installer (`chmod +x ./install && sudo ./install auto`)
- Starts, enables, and verifies the `codedeploy-agent` service status

> **Note:** Make sure the EC2 instance has an **IAM Instance Profile** attached with the required permissions to avoid `Missing credentials` errors in the agent logs.

      chmod +x install_codedeploy.sh
      sudo ./install_codedeploy.sh

If error comes go to the this directory.
         
          sudo tail -n 50 /var/log/aws/codedeploy-agent/codedeploy-agent.log

### 4️⃣ Configure Amazon EC2

- Launch an Ubuntu EC2 instance.
- Install and configure the CodeDeploy agent.
- Attach the required IAM instance profile.
- Configure Nginx as the web server.
- Verify that the application files are available in the Nginx document root.

### 5️⃣ Configure AWS CodePipeline

- Create a pipeline named `codepipeline`.
- Configure CodeCommit as the source stage.
- Configure CodeBuild as the build stage.
- Configure CodeDeploy as the deployment stage.
- Execute the pipeline and monitor each stage.

### 6️⃣ Verify Deployment

- Check the CodeBuild execution status.
- Verify CodeDeploy deployment status.
- Access the EC2 public IP through a browser.
- Verify that the website loads successfully.
- Check the Amazon S3 deployment separately.

---

## 📸 Project Screenshots

```text
📁 screenshots/
│
├── codecommit-repository.png
├── codebuild-success.png
├── codebuild-project.png
├── codepipeline-success.png
├── codedeploy-success.png
└── website-output.png
```

### 1. AWS CodeCommit Repository

Shows the source repository and project files.

### 2. AWS CodeBuild

Shows the configured build project and successful build execution.

### 3. AWS CodeDeploy

Shows the deployment configuration and successful deployment.

### 4. AWS CodePipeline

Shows the automated CI/CD pipeline execution.

### 5. Website Deployment

Shows the deployed website running through Nginx or Amazon S3.

---

## 🧰 Challenges & Troubleshooting

During implementation, I worked on resolving several configuration issues:

| Issue | Resolution |
|---|---|
| CodeDeploy agent credentials issue | Configured the required IAM instance profile and restarted the agent. |
| Existing file overwrite conflicts | Resolved deployment file conflicts. |
| Nginx 403 Forbidden | Corrected the Nginx document root configuration. |
| Deployment validation | Verified the ValidateService lifecycle hook. |

### ✅ Final Verification

- CodeBuild build execution: **Succeeded**
- CodeDeploy deployment: **Succeeded**
- ValidateService lifecycle hook: **Succeeded**
- Nginx HTTP response: **200 OK**

---

## 📚 Key Learnings

Through this project, I gained practical experience in:

- AWS Developer Tools and CI/CD concepts.
- Source code management using CodeCommit.
- Automated builds using CodeBuild.
- Application deployment using CodeDeploy.
- Pipeline orchestration using CodePipeline.
- Linux server administration.
- Nginx configuration and troubleshooting.
- IAM roles and EC2 instance permissions.
- Deployment validation and debugging.

---

## 🔮 Future Improvements

- Integrate GitHub with AWS CI/CD.
- Add automated testing before deployment.
- Implement monitoring using Amazon CloudWatch.
- Add notifications for pipeline failures.
- Introduce separate development and production environments.
- Improve deployment security and rollback strategies.

---

## 👨‍💻 Author

**Shivprasad Vishwanath Suryakar**

🔗 **LinkedIn:**[ https://www.linkedin.com/posts/shivprasad-suryakar-a90695292/
](https://www.linkedin.com/posts/shivprasad-suryakar-a90695292_automated-cicd-on-aws-codepipeline-codedeploy-ugcPost-7539320401752088576-EiVG)

---

## ⭐ Conclusion

This project helped me understand how AWS services work together to automate application build and deployment processes.

It provided valuable hands-on experience with cloud infrastructure, Linux administration, AWS Developer Tools, and DevOps practices.

**Learning by Building. Automating by Practicing. Growing with DevOps.** 🚀

---

⭐ If you find this project useful, feel free to explore the repository and connect with me!
