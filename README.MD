# VerneMQ Proof of Concept (POC) on Kubernetes

This project demonstrates a high-availability (HA) MQTT broker infrastructure using VerneMQ, HAProxy, and a full Observability stack (Prometheus, Loki, Grafana) on Kubernetes. It is designed to validate the "Unified Namespace" architecture for reliable scaling across production lines and locations.

## Architecture

The POC implements a single-cluster architecture designed for robustness and self-healing:

- **Broker Layer**: A StatefulSet of 3 VerneMQ nodes (`vernemq-0`, `vernemq-1`, `vernemq-2`) forming an Erlang cluster.

- **Load Balancing**: HAProxy (deployed as a Deployment/Service) acts as the entry point, distributing MQTT and WebSocket traffic to healthy broker nodes. It performs active health checks on the brokers.

- **Discovery**: Kubernetes Headless Service (`vernemq-headless`) enables automatic peer discovery and clustering.

- **Observability (PLG Stack)**:
  - **Grafana Alloy**: Agent (DaemonSet) that scrapes metrics and logs from all pods.
  - **Prometheus**: Stores time-series metrics (connected clients, message rates, etc.).
  - **Loki**: Stores logs from VerneMQ and HAProxy.
  - **Grafana**: Visualizes the data in a unified dashboard.

## Diagrams

The repository includes draw.io diagrams (XML format) and SVGs visualizing the architecture:

### VerneMQ Single Cluster
Detailed view of the broker and load balancer setup.

![VerneMQ Single Cluster](diagrams/VerneMQ%20Single%20Cluster.drawio.svg)

### PLG Stack
Overview of the observability data flow.

![PLG Stack](diagrams/PLG.drawio.svg)

### VerneMQ Multi-Cluster
Conceptual design for multi-site federation.

![VerneMQ Multi-Cluster](diagrams/VerneMQ%20Multi-Cluster.drawio.svg)

## Prerequisites

- Docker Desktop (with Kubernetes enabled) OR Minikube
- `kubectl` installed and configured
- PowerShell (for running the deployment scripts)

## Deployment Instructions

This POC uses PowerShell scripts to automate the deployment and cleanup process.

### 1. Deploy the Cluster

Run the single-cluster deployment script. This sets up the Namespace, ConfigMaps, Services, StatefulSet, and HAProxy.

```powershell
.\scripts\simple-deploy.ps1
```

**Note**: It might take a few minutes to pull the Docker images.

### 2. Verify the Deployment

Check if all pods are running:

```bash
kubectl get pods -n default
```

You should see:

- 3x `vernemq` pods (Running, 1/1)
- 2x `haproxy` pods (Running, 1/1)

Verify the internal cluster status:

```bash
kubectl exec -it vernemq-0 -n default -- vmq-admin cluster show
```

### 3. Access Dashboards & Interfaces

**HAProxy Stats:**  
Forward port 9000 and open http://localhost:9000

```bash
kubectl port-forward svc/haproxy-lb 9000:9000 -n default
```

**Grafana:**  
Forward port 3000 and open http://localhost:3000 (Default login: `admin` / `admin`)

```bash
kubectl port-forward svc/grafana 3000:3000 -n observability
```

Go to **Dashboards** and view the "VerneMQ Overview".

### 4. Connect MQTT Clients

Connect your MQTT clients (like MQTTX or Ignition) to:

- **Host**: `localhost`
- **Port**: `1883`

## Key Configuration Files

- `k8s/vernemq-configmap.yaml`: Contains the `vernemq.conf`. Crucial settings include:
  - `accept_eula = yes` (Required to start)
  - `listener.http.http_default = 0.0.0.0:8888` (Enables Health Checks & Metrics)

- `k8s/vernemq-statefulset.yaml`: Defines the broker workload. Uses image `vernemq/vernemq:2.1.1`.

- `k8s/haproxy-configmap.yaml`: Configures the load balancing rules and health checks.

## Cleanup

To remove all resources and persistent data (PVCs):

```powershell
.\scripts\delete-all.ps1
```
