# System Architecture Overview

The platform is designed to support heterogeneous scientific workloads,
including MPI simulations, GPU‑accelerated applications, and large‑scale
data processing pipelines.

## Architectural Layers

### 1. Compute Layer
- Kubernetes cluster (multi‑node)
- GPU‑enabled worker nodes
- Container runtime: containerd

### 2. Scheduling Layer
- Volcano for HPC batch workloads
- Kubernetes native scheduling for services
- Gang scheduling for MPI and tightly‑coupled jobs

### 3. Storage Layer
- BeeGFS for high‑throughput parallel I/O
- Ceph RBD for persistent user environments
- S3/MinIO for object storage and dataset distribution

### 4. Application Layer
- JupyterHub for interactive workloads
- Spark Operator for distributed analytics
- MPI workloads for scientific computing

## Data Flow Summary
1. Users submit jobs (MPI, Spark, GROMACS, notebooks)
2. Volcano allocates resources and enforces scheduling policies
3. Workloads access shared storage (BeeGFS/S3)
4. GPU Operator exposes GPU resources to containers
5. Results are persisted to BeeGFS or S3
