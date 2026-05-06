# 10-15 Minute Video Demo Script

Use this as your speaking guide. You can read it naturally and show your screen.

## 1. Introduction - 1 minute

Hello, my project is called Student Task Tracker. It is a small static web
application created to demonstrate a basic DevOps workflow. The purpose of this
project is not to build a complex system. The purpose is to show the main DevOps
stages clearly: development, Git version control, Docker containerization,
CI/CD pipeline, and Infrastructure as Code with Terraform.

## 2. Show Project Architecture - 1 minute

Explain this simple architecture:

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

The application files are inside the `app` folder. Docker uses Nginx to serve
those files. Git tracks the source code. The pipeline checks and builds the
project. Terraform simulates infrastructure setup by generating a deployment
notes file.

## 3. Show the Application - 2 minutes

Open:

```text
app/index.html
```

Explain:

- The page shows a task tracker.
- The user can add a task.
- The user can select a priority.
- The user can click Done to remove a completed task.
- The task list is stored in browser local storage.

Try adding a task:

```text
Record project video
```

Choose priority:

```text
High
```

Click Add Task and show that it appears in the list.

## 4. Show Git Version Control - 2 minutes

Run:

```powershell
git branch
git log --oneline --all --decorate
```

Explain:

- I used Git to track changes.
- I created a development branch named `dev`.
- I used meaningful commits for different stages of the project.
- This represents version control in the DevOps workflow.

## 5. Show Docker Containerization - 2 minutes

Show the Dockerfile:

```text
Dockerfile
```

Explain:

- The project uses the `nginx:1.27-alpine` image.
- The application files are copied into the Nginx web folder.
- Port 80 is exposed inside the container.

Build the image:

```powershell
docker build -t student-task-tracker:latest .
```

Run the container:

```powershell
docker run --rm -p 8080:80 student-task-tracker:latest
```

Open:

```text
http://localhost:8080
```

Explain that the application is now running inside a Docker container.

## 6. Show CI/CD Pipeline - 2 minutes

Show:

```text
scripts/local-pipeline.ps1
```

Explain:

- This is a local simulated CI/CD pipeline.
- It checks required files.
- It runs a simple test.
- It builds a Docker image.
- It runs the container.
- It tests the running web page.

Run:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/local-pipeline.ps1
```

Also show:

```text
.github/workflows/ci.yml
```

Explain that this file can run the same idea in GitHub Actions when code is
pushed to GitHub.

## 7. Show Terraform - 2 minutes

Open:

```text
infra/main.tf
```

Explain:

- Terraform is used for Infrastructure as Code.
- In this project it does not create real cloud resources.
- It safely simulates infrastructure by creating a local deployment notes file.
- This makes the project simple and does not require a cloud account.

Run:

```powershell
cd infra
terraform init
terraform plan
terraform apply
```

Show the generated file:

```text
infra/generated/deployment-notes.txt
```

## 8. Conclusion - 1 minute

This project demonstrates the basic DevOps workflow in a simple way. The
application was developed using HTML, CSS, and JavaScript. Git was used for
version control. Docker was used to package and run the application. A CI/CD
pipeline was added using a local script and GitHub Actions. Terraform was used
to simulate infrastructure setup. The project is small, but it includes the main
concepts of a DevOps workflow.
