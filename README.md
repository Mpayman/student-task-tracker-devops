# Student Task Tracker - Simple DevOps Project

This is a very small static website used to demonstrate a basic DevOps workflow:

1. Development with HTML, CSS, and JavaScript
2. Version control with Git
3. Containerization with Docker
4. CI/CD with a local pipeline script and GitHub Actions
5. Infrastructure as Code simulation with Terraform

The application is intentionally simple so it is easy to edit, understand, and
explain in a class presentation.

## Application Features

- Shows a student task list
- Lets the user add a new task
- Lets the user choose task priority
- Lets the user mark a task as done
- Stores tasks in browser local storage

## Project Structure

```text
simple-devops-project/
  app/
    index.html
    styles.css
    script.js
  docs/
    project-report.md
    video-demo-script.md
  infra/
    main.tf
    variables.tf
    outputs.tf
    terraform.tfvars.example
  scripts/
    local-pipeline.ps1
  .github/
    workflows/
      ci.yml
  Dockerfile
  README.md
```

## Run the App Without Docker

Open this file in a browser:

```text
app/index.html
```

This is useful for quick development.

## Run the App With Docker

Build the Docker image:

```powershell
docker build -t student-task-tracker:latest .
```

Run the container:

```powershell
docker run --rm -p 8080:80 student-task-tracker:latest
```

Open the application:

```text
http://localhost:8080
```

## Run the Local CI/CD Pipeline

The local pipeline checks files, tests the app title, builds the Docker image,
runs the container, tests the web page, and removes the test container.

Run this from the project root:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/local-pipeline.ps1
```

## Run the Terraform Simulation

Go to the `infra` folder:

```powershell
cd infra
terraform init
terraform plan
terraform apply
```

Terraform creates this generated file:

```text
infra/generated/deployment-notes.txt
```

To remove it:

```powershell
terraform destroy
```

## Git Workflow Used

This project uses a simple Git workflow:

- `main` branch for final working code
- `dev` branch for development work
- meaningful commits for each project stage

Example commands:

```powershell
git checkout -b dev
git add .
git commit -m "Create static task tracker application"
git checkout main
git merge dev
```

## CI/CD Workflow

The GitHub Actions file is located at:

```text
.github/workflows/ci.yml
```

It runs when code is pushed to `main` or `dev`. It checks important files, runs a
small test, and builds the Docker image.

## Tools Used

- HTML, CSS, JavaScript: application development
- Git: version control
- Docker: containerization
- GitHub Actions: CI/CD pipeline
- Terraform: Infrastructure as Code simulation
