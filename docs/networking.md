# Networking Architecture

This document describes the networking model of the HPC/AI Kubernetes platform,
with a focus on performance, security, and compatibility with distributed
scientific workloads.

## 1. CNI Layer

The platform uses a high‑performance CNI plugin (Calico or Cilium) providing:

- Pod‑to‑pod connectivity  
- NetworkPolicy enforcement  
- IP address management  
- Optional encryption (WireGuard / IPSec)  

---

## 2. HPC Networking Requirements

### 2.1 Low Latency
MPI and tightly‑coupled workloads require minimal communication overhead.

### 2.2 High Throughput
Parallel I/O and GPU workloads benefit from:

- 25/40/100 GbE  
- RDMA (optional)  
- Jumbo frames  

### 2.3 Predictable Topology
Node pools are designed to ensure:

- Homogeneous NICs  
- Consistent GPU topology  
- NUMA alignment  

---

## 3. MPI Networking

### 3.1 Overlay Network
By default, MPI traffic flows over the Kubernetes overlay network.

### 3.2 RDMA Support (Optional)
If the cluster includes Infiniband or RoCE:

- RDMA device plugins must be deployed  
- MPI images must include RDMA‑enabled libraries  
- Nodes must expose RDMA interfaces to pods  

---

## 4. Service Exposure

### 4.1 Internal Services
- JupyterHub  
- Spark Operator  
- Volcano Scheduler  
- MinIO / S3  

### 4.2 External Access
Ingress controllers provide:

- HTTPS termination  
- Authentication integration  
- Routing to JupyterHub and dashboards  

---

## 5. Network Security

### 5.1 NetworkPolicies
Used to enforce:

- Namespace isolation  
- Restricted lateral movement  
- Controlled access to storage services  

### 5.2 Pod Security
- Non‑privileged containers where possible  
- GPU and RDMA workloads use controlled device plugins  

---

## 6. Performance Optimization

- Enable jumbo frames where supported  
- Prefer node pools with homogeneous NICs  
- Use topology‑aware scheduling for GPU and NUMA workloads  
- Monitor network saturation via DCGM and Prometheus  
