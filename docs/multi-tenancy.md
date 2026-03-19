# Multi‑Tenancy Architecture

This document outlines the multi‑tenancy model used to support multiple
research groups, projects, and user communities on the HPC/AI platform.

## 1. Overview

The platform implements multi‑tenancy across four dimensions:

1. Namespace isolation  
2. Scheduling isolation  
3. Storage isolation  
4. Network isolation  

This ensures fairness, security, and predictable performance.

---

## 2. Namespace Isolation

Each team or project receives a dedicated Kubernetes namespace.

### 2.1 Resource Quotas
Namespaces enforce:

- CPU and memory quotas
- GPU quotas (if applicable)
- Storage quotas (Ceph, BeeGFS, S3)

### 2.2 RBAC Policies
Role‑based access control restricts:

- Who can submit jobs
- Who can manage resources
- Who can access logs and metrics

---

## 3. Scheduling Isolation

### 3.1 Volcano Queues
Each tenant or workload class is mapped to a Volcano queue.

Queues enforce:

- Priority tiers
- Resource fairness (DRF)
- Preemption policies

### 3.2 Workload Classes
Typical classes include:

- Research / HPC  
- AI / GPU  
- Interactive / JupyterHub  
- Batch / ETL  

---

## 4. Storage Isolation

### 4.1 Ceph RBD
Used for persistent user environments (e.g., JupyterHub).

### 4.2 BeeGFS
Project‑level directories can be isolated with POSIX permissions.

### 4.3 S3 / MinIO
Buckets or prefixes are assigned per team.

---

## 5. Network Isolation

### 5.1 NetworkPolicies
Restrict cross‑namespace communication.

### 5.2 Service Access Control
Only approved namespaces can access:

- S3 endpoints  
- Databases  
- Internal APIs  

---

## 6. Authentication & Authorization

### 6.1 Authentication
Supported mechanisms:

- OAuth2 / OIDC (Keycloak, Azure AD, GitHub)
- LDAP / Active Directory

### 6.2 Authorization
RBAC roles are assigned per namespace and per workload type.

---

## 7. Best Practices

- Use separate queues for production and exploratory workloads  
- Apply strict NetworkPolicies for sensitive research data  
- Use S3 bucket policies for cross‑team isolation  
- Monitor usage via Prometheus and Grafana dashboards  
