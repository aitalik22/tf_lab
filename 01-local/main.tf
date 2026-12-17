terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "hello" {
  filename        = "${path.module}/output/hello.txt"
  content         = "Лабораторная работа 16 - Слепцов Айтал\n"
  file_permission = "0644"
}
