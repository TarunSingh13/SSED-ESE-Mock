variable "frontend_image" {
  description = "TaskFlow frontend Docker image"
  type        = string
  default     = "localhost:5000/ssed-frontend:1.0.0"
}

variable "frontend_port" {
  description = "Host port for TaskFlow frontend"
  type        = number
  default     = 8082
}