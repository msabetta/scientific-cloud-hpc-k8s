# HPC Scheduling Strategy

This document describes the scheduling architecture used to support
high‑performance and tightly‑coupled scientific workloads on Kubernetes.

## 1. Introduction

HPC workloads differ significantly from traditional cloud‑native applications.
They require:

- Deterministic resource allocation
- Simultaneous startup of all tasks (gang scheduling)
- High‑performance networking
- Predictable node topology
- Efficient use of CPU, GPU, and memory resources

To meet these requirements, the platform integrates the **Volcano Scheduler**.

---

## 2. Scheduling Requirements for HPC

### 2.1 Tightly‑Coupled Workloads
Applications such as MPI, GROMACS, NAMD, and CFD solvers require all ranks to
start together and communicate with minimal latency.

### 2.2 Resource Guarantees
HPC jobs typically require:

- Exclusive access to CPU cores
- GPU affinity and topology awareness
- NUMA‑aligned memory allocation
- High‑throughput shared storage

### 2.3 Queue‑Based Governance
Workloads are submitted to queues that enforce:

- Priority tiers
- Resource quotas
- Fair‑share scheduling

---

## 3. Volcano Scheduling Model

### 3.1 Gang Scheduling
Ensures that all pods belonging to a job are scheduled simultaneously.
If the required number of replicas is unavailable, the job waits.

### 3.2 Dominant Resource Fairness (DRF)
Balances resource usage across teams and workloads.

### 3.3 Priority and Preemption
High‑priority workloads can reclaim resources from lower‑priority jobs.

### 3.4 Binpacking and Node Ordering
Optimizes node utilization while respecting