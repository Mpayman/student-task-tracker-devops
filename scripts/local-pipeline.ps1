Write-Host "Stage 1: Checking required files..."
$requiredFiles = @(
    "app/index.html",
    "app/styles.css",
    "app/script.js",
    "Dockerfile",
    "infra/main.tf"
)

foreach ($file in $requiredFiles) {
    if (-not (Test-Path $file)) {
        Write-Error "Missing required file: $file"
        exit 1
    }
}

Write-Host "Stage 2: Running simple application test..."
$indexContent = Get-Content "app/index.html" -Raw
if ($indexContent -notmatch "Student Task Tracker") {
    Write-Error "Application title was not found in app/index.html"
    exit 1
}

Write-Host "Stage 3: Building Docker image..."
docker build -t student-task-tracker:latest .
if ($LASTEXITCODE -ne 0) {
    Write-Error "Docker build failed"
    exit 1
}

Write-Host "Stage 4: Running Docker container..."
docker rm -f student-task-tracker-demo 2>$null
docker run -d --name student-task-tracker-demo -p 8080:80 student-task-tracker:latest
if ($LASTEXITCODE -ne 0) {
    Write-Error "Docker run failed"
    exit 1
}

Start-Sleep -Seconds 2

Write-Host "Stage 5: Testing the running container..."
$response = Invoke-WebRequest -Uri "http://localhost:8080" -UseBasicParsing
if ($response.Content -notmatch "Student Task Tracker") {
    Write-Error "Container test failed"
    docker rm -f student-task-tracker-demo
    exit 1
}

Write-Host "Stage 6: Cleaning up demo container..."
docker rm -f student-task-tracker-demo

Write-Host "Pipeline completed successfully."
