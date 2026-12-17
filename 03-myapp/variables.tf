variable "replicas" {
  description = "Количество контейнеров"
  type        = number
  default     = 3
}

variable "base_port" {
  description = "Первый внешний порт"
  type        = number
  default     = 9000
}

variable "memory_mb" {
  description = "Ограничение памяти в МБ"
  type        = number
  default     = 128
}
