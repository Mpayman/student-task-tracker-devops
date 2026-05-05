variable "app_name" {
  description = "Name of the demo application."
  type        = string
  default     = "Student Task Tracker"
}

variable "docker_image" {
  description = "Docker image name used for the application."
  type        = string
  default     = "student-task-tracker:latest"
}

variable "host_port" {
  description = "Local computer port mapped to the container."
  type        = number
  default     = 8080
}
