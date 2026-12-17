variable "replicas" {
  description = "Сколько контейнеров запустить"
  type        = number
  default     = 2
}

variable "base_port" {
  description = "Внешний порт первого контейнера"
  type        = number
  default     = 8081
}
