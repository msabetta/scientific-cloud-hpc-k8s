# HPC & Scientific Computing Platform on Kubernetes

This repository contains the full documentation and configuration required to
deploy a modern High‑Performance Computing and Data Science platform on
Kubernetes. The system integrates GPU acceleration, HPC scheduling, distributed
storage, interactive environments, and large‑scale data processing frameworks.

This repository contains a complete infrastructure for a non-commercial Kubernetes-based scientific cloud, designed for:

- scientific experiments
- numerical simulations (MPI, GPU)
- massive data analysis (Spark, Dask)
- AI/ML workloads

## Core Components

The platform integrates the following components:

- **NVIDIA GPU Operator** – GPU lifecycle management  
- **Volcano Scheduler** – HPC‑grade batch scheduling  
- **Spark Operator** – Distributed data processing  
- **JupyterHub** – Multi‑user interactive environment  
- **BeeGFS / Ceph / S3** – High‑performance storage layers  
- **MPI Workloads** – Multi‑node scientific simulations  

Each component is documented in a dedicated file under `docs/`.


## Struttura della folder k8s
- `k8s/base`: namespace, quote, storage, networking
- `k8s/hpc`: scheduler HPC + job MPI
- `k8s/jupyterhub`: ambienti interattivi
- `k8s/spark`: job Spark su Kubernetes
- `k8s/dask`: cluster Dask on-demand


## Documentation Structure

```
docs/
  ├── architecture.md
  ├── hpc-scheduling.md
  ├── multi-tenancy.md
  ├── networking.md
  ├── storage.md
  ├── storage-performance.md
  ├── gpu-architecture.md
  ├── jupyterhub.md
  ├── spark-operator.md
  ├── mpi-hpc.md
  ├── s3-minio.md
  ├── best-practices.md
  ├── onboarding-guide.md
  ├── disaster-recovery.md
  └── troubleshooting.md
```

## Installation Prerequisites

Before deploying the platform, ensure that the following prerequisites are met.
These requirements guarantee that the cluster can support GPU‑accelerated
workloads, HPC scheduling, distributed storage, and data‑intensive applications.

### 1. Kubernetes Cluster Requirements
- Kubernetes version **1.25+** (recommended: 1.27 or later)
- Highly available control plane (3+ nodes recommended)
- Worker nodes configured as:
  - **CPU nodes** for general workloads
  - **GPU nodes** for AI/ML and accelerated HPC
- Container runtime: **containerd**
- Full administrative access (`kubectl`)

### 2. Networking Requirements
- CNI plugin: **Calico** or **Cilium**
- Minimum recommended bandwidth: **25 GbE**
- Optional: RDMA‑capable network (Infiniband or RoCE)
- DNS and service networking fully operational
- Ingress controller installed (NGINX or Traefik)

### 3. Storage Backends
The platform relies on multiple storage layers:

#### BeeGFS (HPC parallel filesystem)
- BeeGFS management, metadata, and storage servers deployed
- BeeGFS CSI driver installed
- StorageClass `beegfs-sc` configured

#### Ceph RBD (persistent block storage)
- Ceph cluster reachable from Kubernetes nodes
- StorageClass for RBD volumes configured

#### S3 / MinIO (object storage)
- S3 endpoint reachable from all namespaces
- Access credentials stored as Kubernetes Secrets
- Buckets created for datasets and job outputs

### 4. GPU Requirements (if applicable)
- NVIDIA GPUs supported by the GPU Operator
- BIOS and kernel configured for GPU passthrough
- Secure Boot disabled or signed drivers enabled
- Kernel headers installed on GPU nodes

### 5. Required Cluster Add‑Ons
- **Helm 3.10+**
- **Cert‑Manager**
- **Prometheus Operator** (recommended)
- **Metrics Server**

### 6. Authentication & Access Control
- Identity provider configured (OIDC, LDAP, or SAML)
- RBAC roles defined per namespace
- Administrative access to create CRDs and cluster‑wide resources

### 7. Recommended Hardware Baseline
For production deployments:

- **6+ worker nodes**
  - 3 CPU‑only nodes
  - 3 GPU nodes
- **128 GB RAM per node**
- **High‑performance storage** (BeeGFS or equivalent)
- **25/40/100 GbE networking**

## Deployment Workflow

1. Validate cluster prerequisites  
2. Install Cert‑Manager  
3. Deploy GPU Operator (if applicable)  
4. Deploy BeeGFS CSI and Ceph RBD StorageClasses  
5. Deploy Volcano Scheduler  
6. Deploy Spark Operator  
7. Deploy MinIO or configure external S3  
8. Deploy JupyterHub  
9. Validate with test workloads (MPI, Spark, GPU)  


## Fast deployment

Run this code below:

```
./scripts/deploy.sh
```

## Support & Contributions

For issues, enhancements, or contributions:
- Open a GitHub issue  
- Contact the HPC/AI platform administrators  
- Refer to the onboarding guide for user support  