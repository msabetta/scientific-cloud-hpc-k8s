# MPI Workloads on Kubernetes

The platform supports multi‑node MPI workloads using Volcano for gang
scheduling and BeeGFS for shared storage.

## Components
- OpenMPI runtime
- Custom HPC Docker images
- Volcano Job CRD
- Shared filesystem (BeeGFS)

## Execution Flow
1. Volcano allocates all required pods simultaneously
2. MPI runtime discovers peers via Kubernetes DNS
3. Workloads exchange messages over the CNI network
4. Output is written to BeeGFS

## Example Files
- `hpc/mpi/Dockerfile`
- `mpi_hello.c`
- `gromacs-job.yaml`
