# Student Task Tracker - DevOps Final Project

A lightweight Student Task Management site developed to show the basic process of creating an app, using version control, containerizing, automating CI/CD, and simulating Infrastructure as Code.

The application is kept as simple as possible, so that the DevOps process can be clearly explained during the demonstration.

## Project Overview

Student Task Tracker is a static web application designed using HTML, CSS and JavaScript. It assists students to plan academic activities, prioritize them, and accomplish activities from an active list of tasks.

The DevOps portion of the project incorporates a Dockerfile for containerization, a GitHub Actions CI workflow, a local pipeline script and Terraform files for simulating local infrastructure.

## Application Features

- Shows a student academic task list
- Lets the user add a new task
- Lets the user choose a priority level
- Lets the user complete/remove finished tasks
- Stores tasks in browser local storage
- Uses a clean, responsive academic dashboard design

## Project Structure

```text
simple-devops-project/
  app/
    index.html
    styles.css
    script.js

  .github/
    workflows/
      ci.yml

  scripts/
    local-pipeline.ps1

  infra/
    README.md
    main.tf
    variables.tf
    outputs.tf
    terraform.tfvars.example

  Dockerfile
  README.md
  .gitignore
  .dockerignore
```

## Prerequisites

Before running this project, install:

- Git
- Docker Desktop
- Terraform
- PowerShell
- A modern web browser

## Run the Application Without Docker

Open the application directly in a browser:

```text
app/index.html
```

This allows quick testing of the HTML, CSS, and JavaScript files.

## Run the Application With Docker

Build the Docker image:

```powershell
docker build -t student-task-tracker:latest .
```

Run the Docker container:

```powershell
docker run --rm -p 8080:80 student-task-tracker:latest
```

Open the application in the browser:

```text
http://localhost:8080
```

Docker runs the website inside a container using Nginx. This makes the application more consistent and easier to demonstrate as a deployment environment.

## Run the Local Pipeline

The local pipeline script tests the required files, tests application title, builds docker image, runs it, tests web page and removes demo container.

Run this command from the project root:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/local-pipeline.ps1
```

Expected final message:

```text
Pipeline completed successfully.
```

## GitHub Actions CI

The GitHub Actions workflow is located at:

```text
.github/workflows/ci.yml
```

The workflow executes during code pushed to the `main` or `dev` branch and when pull request is opened for main.

The CI workflow:

- Checks required project files
- Validates important application content
- Confirms the JavaScript local storage feature exists
- Builds the Docker image

## Terraform Infrastructure Simulation

The terraform files are stored in the `infra` folder.

In this project Terraform simulates Infrastructure as Code by creating a local generated file with deployment information instead of creating real cloud resources.

Run these commands from the `infra` folder:

```powershell
cd infra
terraform init
terraform plan
terraform apply
```

When Terraform asks for confirmation, type:

```text
yes
```

To remove the generated infrastructure file:

```powershell
terraform destroy
```

## Git Workflow

This project uses a simple Git workflow:

- `main` branch for the final working version
- `dev` branch for development changes
- Meaningful commits for each stage of the project

Example commands:

```powershell
git checkout -b dev
git add .
git commit -m "Update student task tracker interface"
git checkout main
git merge dev
```

## Tools Used

- HTML, CSS, and JavaScript for application development
- Git and GitHub for version control
- Docker and Nginx for containerization
- GitHub Actions for CI automation
- PowerShell for the local pipeline script
- Terraform for Infrastructure as Code simulation
