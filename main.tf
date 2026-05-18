terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.29"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "minikube"
}


resource "kubernetes_namespace" "demo" {
  metadata {
    name = "julianikv"
  }
}


resource "kubernetes_secret" "app_secret" {
  metadata {
    name      = "app-secret"
    namespace = kubernetes_namespace.demo.metadata[0].name
  }

  data = {
    USERNAME = "admin"
    PASSWORD = "48789644086"
  }

  type = "Opaque"
}

resource "kubernetes_service" "nginx_svc" {
  metadata {
    name      = "nginx-svc"
    namespace = kubernetes_namespace.demo.metadata[0].name
    labels = { app = "web" }
  }

  spec {
    selector = { app = "web" }

    port {
      port        = 80
      target_port = 80
    }

    type = "NodePort"
  }
}
