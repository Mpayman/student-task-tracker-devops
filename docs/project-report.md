# Student Task Tracker DevOps Project Report

**Student Name:** Your Name  
**Course:** DevOps / Software Engineering  
**Project Title:** Student Task Tracker  
**Date:** May 2026

## 1. Introduction

DevOps is a software development approach that connects development and
operations work. In a traditional software process, developers write code and
then another team may be responsible for running and deploying the application.
In DevOps, these stages are connected more closely. The goal is to make software
development, testing, building, and deployment faster, clearer, and more
reliable.

This project is a small DevOps demonstration project called Student Task
Tracker. The application itself is simple, because the main focus of the project
is to show the DevOps workflow. The project includes application development,
Git version control, Docker containerization, a basic CI/CD pipeline, and
Infrastructure as Code using Terraform.

The project can run completely on a local computer. It does not require a cloud
account. This makes it easier to understand and demonstrate. Even though the
project is small, it includes the main ideas used in real DevOps projects.

<div style="page-break-after: always;"></div>

## 2. Project Overview

The Student Task Tracker is a static web application built with HTML, CSS, and
JavaScript. The application allows a user to manage a small task list. A user can
add a new task, select a priority level, and remove a task when it is complete.
The application stores tasks in the browser local storage, so the task list can
remain available after refreshing the page.

The application is intentionally simple. A simple application is easier to test,
containerize, and explain. The DevOps tools around the application are the most
important part of this project.

The project architecture is:

```text
User Browser
    |
    v
Docker Container
    |
    v
Nginx Web Server
    |
    v
Static HTML/CSS/JS Application
```

When running without Docker, the user can open `app/index.html` directly in the
browser. When running with Docker, the application is served by Nginx inside a
container. The local computer maps port 8080 to port 80 inside the container.
The user then opens `http://localhost:8080`.

## 3. Application Description

The application has three main files:

```text
app/index.html
app/styles.css
app/script.js
```

The `index.html` file contains the structure of the web page. It includes the
title, the task form, and the task list area. The `styles.css` file controls the
visual design, including colors, spacing, panels, buttons, and responsive mobile
layout. The `script.js` file contains the application behavior. It loads default
tasks, saves tasks to local storage, adds new tasks, and removes completed tasks.

The user workflow is simple:

1. Open the application.
2. Type a task name.
3. Select a priority.
4. Click Add Task.
5. Click Done when the task is complete.

This basic functionality is enough to show that the application works before and
after containerization.

<div style="page-break-after: always;"></div>

## 4. Tools Used

Several tools were used in this project. Each tool represents a common part of a
DevOps workflow.

### HTML, CSS, and JavaScript

HTML, CSS, and JavaScript were used to build the application. This choice keeps
the project simple because it does not need extra packages or a backend server.
The application can run directly in a browser or inside a Docker container.

### Git

Git was used for version control. Version control is important because it stores
the history of changes in a project. It also makes it possible to use branches.
In this project, a `dev` branch was used for development work and the `main`
branch represents the final working version.

Useful Git commands for this project include:

```powershell
git status
git branch
git log --oneline
git checkout -b dev
git add .
git commit -m "Create static task tracker application"
```

### Docker

Docker was used to containerize the application. A container packages the
application and the environment needed to run it. This makes the application
easier to run on different computers.

The Dockerfile uses Nginx:

```dockerfile
FROM nginx:1.27-alpine
COPY app/ /usr/share/nginx/html/
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

Nginx is used because the project is a static website. The Docker image copies
the files from the `app` folder into the Nginx web folder. When the container
runs, Nginx serves the application.

### GitHub Actions

GitHub Actions was added as the CI/CD pipeline configuration. The workflow file
is stored in `.github/workflows/ci.yml`. It runs on pushes to `main` and `dev`
and on pull requests to `main`.

### Terraform

Terraform was used for Infrastructure as Code. This project uses Terraform in a
safe local simulation. It creates a local text file with deployment information.
In a real project, Terraform could create cloud resources such as servers,
networks, databases, or storage.

<div style="page-break-after: always;"></div>

## 5. CI/CD Pipeline Explanation

CI/CD means Continuous Integration and Continuous Delivery or Deployment. In
simple words, it means the project is checked, tested, built, and prepared for
deployment automatically.

This project includes two CI/CD examples:

1. A local pipeline script: `scripts/local-pipeline.ps1`
2. A GitHub Actions workflow: `.github/workflows/ci.yml`

The local pipeline script is useful for demonstration because it can run on a
local computer. It performs these stages:

1. Checks that required files exist.
2. Runs a basic application test.
3. Builds the Docker image.
4. Runs the Docker container.
5. Tests the running web page.
6. Stops and removes the demo container.

The command to run the local pipeline is:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/local-pipeline.ps1
```

The GitHub Actions workflow performs similar checks in GitHub. It checks out the
repository, verifies important files, tests that the application title exists,
and builds the Docker image.

The pipeline is simple, but it shows the main idea clearly. In a larger project,
the pipeline could include more automated tests, security scanning, deployment
to a server, and notifications.

## 6. Docker Build and Deployment

The application can be built as a Docker image using this command:

```powershell
docker build -t student-task-tracker:latest .
```

After the image is built, the application can be run with:

```powershell
docker run --rm -p 8080:80 student-task-tracker:latest
```

This command maps port 8080 on the local computer to port 80 inside the
container. After running the container, the application is available at:

```text
http://localhost:8080
```

This demonstrates a basic deployment. The application is no longer just a local
file. It is packaged into a container and served by a web server.

<div style="page-break-after: always;"></div>

## 7. Infrastructure as Code With Terraform

Infrastructure as Code means writing infrastructure configuration in files
instead of creating everything manually. This makes infrastructure easier to
repeat, review, and version control.

The Terraform files are stored in the `infra` folder:

```text
infra/main.tf
infra/variables.tf
infra/outputs.tf
infra/terraform.tfvars.example
```

This project uses the Terraform local provider. Instead of creating a cloud
server, it creates a local file:

```text
infra/generated/deployment-notes.txt
```

The generated file contains:

- Application name
- Application type
- Docker image name
- Local application URL

The Terraform commands are:

```powershell
cd infra
terraform init
terraform plan
terraform apply
```

To remove the generated infrastructure file, the command is:

```powershell
terraform destroy
```

This is a simulation, but it still demonstrates the Terraform workflow. The
project shows that infrastructure can be defined in code, planned, applied, and
destroyed.

## 8. Challenges Faced and Solutions

One challenge was choosing the correct project size. A very large application
would make the project difficult to explain. The solution was to create a small
static web application and focus on the DevOps workflow.

Another challenge was demonstrating infrastructure without a cloud provider. The
solution was to use Terraform with a local simulation. This avoids cloud
accounts, cost, and complex setup.

Another challenge was making the CI/CD pipeline simple but meaningful. The
solution was to create a local PowerShell pipeline and a GitHub Actions workflow.
The local script is easy to show in a video, and the GitHub Actions file shows
how the same idea can work in a real repository.

## 9. Conclusion

The Student Task Tracker project successfully demonstrates a basic DevOps
workflow. The application was developed using HTML, CSS, and JavaScript. Git was
used to track changes and manage branches. Docker was used to containerize the
application. A basic CI/CD workflow was created using a local script and GitHub
Actions. Terraform was used to simulate Infrastructure as Code.

The project is simple, but it includes the important DevOps concepts required
for the assignment. It can be run locally, explained clearly in a video, and
extended later if needed.

## 10. References

- Docker documentation
- Git documentation
- GitHub Actions documentation
- Terraform documentation
- Nginx Docker image documentation
