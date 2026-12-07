
terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "2.38.0"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "kind-devops-lab"
}

resource "kubernetes_deployment" "web" {
  metadata {
    name = "terraform-web"
    labels = {
      app = "terraform-web"
    }
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "terraform-web"
      }
    }

    template {
      metadata {
        labels = {
          app = "terraform-web"
        }
      }

      spec {
        container {
          name  = "web"
          image = "devops-web:v1"

          image_pull_policy = "IfNotPresent"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "web" {
  metadata {
    name = "terraform-web-service"
  }

  spec {
    selector = {
      app = kubernetes_deployment.web.metadata[0].labels.app
    }

    port {
      port        = 80
      target_port = 80
    }

    type = "ClusterIP"
  }
}
