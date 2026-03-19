# Storage Architecture

The platform integrates multiple storage backends to support diverse workload
requirements.

## BeeGFS – High‑Performance Parallel Filesystem
Used for:
- MPI workloads
- GROMACS and molecular dynamics simulations
- High‑throughput scientific pipelines

### Characteristics
- POSIX‑compliant
- Distributed metadata and data servers
- Excellent performance for parallel I/O

### Kubernetes Integration
- CSI driver: `csi.beegfs.io`
- StorageClass: `beegfs-sc`
- Access mode: `ReadWriteMany`

## Ceph RBD – Persistent Block Storage
Used for:
- JupyterHub user home directories
- Stateful applications

## S3 / MinIO – Object Storage
Used for:
- Spark input/output datasets
- Model checkpoints
- Archival data
