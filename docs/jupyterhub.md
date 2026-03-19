# JupyterHub

JupyterHub provides a multi‑user interactive environment for data science,
machine learning, and exploratory research.

## Features
- User‑isolated notebook servers
- CPU and GPU resource profiles
- Persistent storage via Ceph RBD
- Integration with Spark and Dask
- Authentication extensibility (OAuth, LDAP, Keycloak)

## Configuration Files
- `jupyterhub/config.yaml`
- `profiles/*.yaml`

## Resource Profiles
- CPU Small (2 cores, 4GB RAM)
- CPU Large (8 cores, 32GB RAM)
- GPU (1 GPU, 4 cores, 16GB RAM)
