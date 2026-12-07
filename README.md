# Cloud Infrastructure Automation & Kubernetes Observability Platform

## Overview
A local DevOps project demonstrating containerized application deployment, Kubernetes orchestration, infrastructure automation, monitoring, and alerting.

## Architecture

Developer → Docker → Kind Kubernetes Cluster → Application Pods  
Terraform → Kubernetes Deployment & Service  
Prometheus → Metrics Collection  
Grafana → Monitoring Dashboards  
Alertmanager → Alert Routing

## Technologies Used
- Docker
- Kubernetes (Kind)
- Terraform
- Prometheus
- Grafana
- Alertmanager
- Helm
- Windows / WSL2

## Features
- Containerized Nginx web application
- Kubernetes Deployment with replicas
- Service-based application access
- Kubernetes self-healing demonstration
- Prometheus monitoring stack
- Grafana dashboards
- CPU alert rule
- Terraform-managed Kubernetes Deployment and Service
- Local development without cloud infrastructure costs

## Project Structure

```text
DevOps-Observability/
├── app/
│   ├── Dockerfile
│   └── index.html
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
├── monitoring/
│   └── cpu-alert.yaml
├── terraform/
│   └── main.tf
├── .gitignore
└── README.md
```

## Setup

### Build Docker Image

```bash
cd app
docker build -t devops-web:v1 .
```

### Create Local Kubernetes Cluster

```bash
kind create cluster --name devops-lab
```

### Load Image Into Kind

```bash
kind load docker-image devops-web:v1 --name devops-lab
```

### Deploy Application

```bash
kubectl apply -f k8s/
```

### Install Monitoring Stack

```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm install monitoring prometheus-community/kube-prometheus-stack -n monitoring
```

## Monitoring Access

Grafana:

```bash
kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80
```

Prometheus:

```bash
kubectl port-forward -n monitoring svc/monitoring-kube-prometheus-prometheus 9090:9090
```

## Self-Healing Demonstration

Delete one application pod:

```bash
kubectl delete pod <pod-name>
```

Observe Kubernetes automatically create a replacement pod:

```bash
kubectl get pods -w
```

## Learning Outcomes
- Container image creation and deployment
- Kubernetes workloads and service discovery
- Terraform resource management
- Monitoring and alerting fundamentals
- Troubleshooting containerized infrastructure

## Future Improvements
- GitHub Actions CI pipeline
- Alertmanager email notifications
- Application-level metrics
- Argo CD GitOps integration
- Automated infrastructure provisioning

## Disclaimer
This project currently runs locally using Kind. It does not deploy production infrastructure or use AWS.
