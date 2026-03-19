# Platform Best Practices

This document summarizes operational and architectural best practices for
running HPC and AI workloads on Kubernetes.

## 1. Cluster Design

- Use homogeneous node pools for HPC workloads
- Separate GPU and CPU nodes
- Use high‑bandwidth networking (25/40/100 GbE)

## 2. Scheduling

- Use Volcano queues for workload isolation
- Enable gang scheduling for MPI
- Use priority tiers for production workloads

## 3. Storage

- Use BeeGFS for HPC workloads
- Use Ceph RBD for user environments
- Use S3 for analytics and ML pipelines

## 4. Security

- Enforce RBAC per namespace
- Apply NetworkPolicies by default
- Rotate S3 credentials regularly

## 5. Monitoring

- Use Prometheus + Grafana dashboards
- Monitor GPU health via DCGM
- Track storage performance with IOR and mdtest

## 6. User Experience

- Provide curated JupyterHub profiles
- Offer pre‑built containers for HPC and ML
- Document common workflows clearly
