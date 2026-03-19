# NVIDIA GPU Operator

The GPU Operator automates the deployment and lifecycle management of NVIDIA
GPU components across the Kubernetes cluster.

## Responsibilities
- Driver installation and upgrades
- NVIDIA Container Toolkit
- Device Plugin for GPU resource exposure
- DCGM Exporter for GPU telemetry
- MIG configuration (optional)

## Deployment Notes
- Requires GPU‑enabled nodes
- Compatible with containerd
- Values file: `nvidia-gpu-operator-values.yaml`
