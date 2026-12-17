# Automated CI/CD Deployment on AWS (CodePipeline, CodeBuild, CodeDeploy & Nginx)

An end-to-end automated deployment pipeline on AWS (`us-east-1`) to build, package, and deploy a static web application (`index.html`) to an Ubuntu EC2 instance running **Nginx**.

## Architecture & Pipeline Flow

```text
Source Repository (CodeCommit / Git)
        │
        ▼
AWS CodePipeline (ec2-wuht-cideioeoe)
        │
        ▼
AWS CodeBuild (buildspec.yml)
        │  Packages: index.html, appspec.yml, scripts/**/*
        ▼
AWS CodeDeploy (codepipeline-app / ec2-deploy-group)
        │  Deploys to /usr/share/nginx/html/ & runs lifecycle hooks
        ▼
Ubuntu EC2 Instance + Nginx
```

## Project Structure

```text
.
├── index.html
├── buildspec.yml
├── appspec.yml
├── scripts/
│   ├── install_nginx.sh
│   └── restart_nginx.sh
└── README.md
```

## Configuration Files

### 1. `buildspec.yml`

```yaml
version: 0.2

phases:
  build:
    commands:
      - echo "Build started on $(date)"
      - echo "Preparing files for S3 and EC2 deployment..."
artifacts:
  files:
    - index.html
    - appspec.yml
    - scripts/**/*
```

### 2. `appspec.yml`

```yaml
version: 0.0
os: linux
files:
  - source: /index.html
    destination: /usr/share/nginx/html/
file_exists_behavior: OVERWRITE
hooks:
  BeforeInstall:
    - location: scripts/install_nginx.sh
      timeout: 300
      runas: root
  AfterInstall:
    - location: scripts/restart_nginx.sh
      timeout: 300
      runas: root
```

## Key Engineering & Troubleshooting Highlights

* **CodeDeploy Agent Authentication:** Attached an IAM instance profile role to the EC2 instance and restarted `codedeploy-agent` to resolve missing credentials.
* **Existing File Overwrites:** Configured `file_exists_behavior: OVERWRITE` in `appspec.yml` so updates to `index.html` deploy cleanly without existing-file conflicts.
* **Nginx `403 Forbidden` Resolution:** Identified a root directory mismatch (`directory index of "/var/www/html/" is forbidden`), updated `root` to `/usr/share/nginx/html` in the Nginx configuration (`/etc/nginx/sites-available/default` / `/etc/nginx/sites-enabled/default`), validated with `sudo nginx -t`, reloaded Nginx, and verified `HTTP/1.1 200 OK`.
* **Lifecycle Hook Troubleshooting:** Investigated deployment lifecycle events (including `ApplicationStop`) and `/var/log/aws/codedeploy-agent/codedeploy-agent.log` to ensure smooth deployment execution.

## How to Push Updates (`index.html`)

1. Update `index.html` locally.
2. Commit and push changes to the repository:
   ```bash
   git add index.html
   git commit -m "Update index.html"
   git push
   ```
3. **CodePipeline** automatically triggers **Source → Build → Deploy**, updating `/usr/share/nginx/html/index.html` on the target EC2 instance.
4. Hard-refresh the browser (`Ctrl + Shift + R` or `Cmd + Shift + R`) to verify the live changes.

## Security Note

Do not commit or publish sensitive details such as AWS Account IDs, Public IP addresses, or credentials in this repository.
