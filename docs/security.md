# Security Architecture

This document outlines the security model of the HPC/AI platform, covering
authentication, authorization, network isolation, data protection, and
operational security controls.

## 1. Security Principles

The platform follows industry‑standard security principles:

- **Least privilege** – users and services receive only the permissions they need.
- **Defense in depth** – multiple layers of protection across compute, network, and storage.
- **Zero trust** – no implicit trust between namespaces, services, or users.
- **Auditability** – all critical operations are logged and monitored.

---

## 2. Authentication

Supported authentication providers:

- OAuth2 / OIDC (Keycloak, Azure AD, GitHub)
- LDAP / Active Directory
- Local accounts (development only)

JupyterHub integrates directly with the chosen identity provider.

---

## 3. Authorization (RBAC)

Authorization is enforced through Kubernetes RBAC:

- RoleBindings per namespace
- ClusterRoles for platform administrators
- Fine‑grained permissions for job submission, logs, and storage access

---

## 4. Network Security

### 4.1 NetworkPolicies
Used to restrict:

- Cross‑namespace communication
- Access to internal services (S3, databases, dashboards)
- Lateral movement between workloads

### 4.2 Ingress Security
- TLS termination
- Optional OAuth2 proxy
- Rate limiting and request filtering

---

## 5. Storage Security

### 5.1 BeeGFS
- POSIX permissions for project isolation
- Optional encryption at rest (filesystem‑level)

### 5.2 Ceph RBD
- Per‑user volumes
- Encrypted RBD pools (optional)

### 5.3 S3 / MinIO
- Bucket‑level access policies
- Secret‑based credential injection

---

## 6. Secrets Management

- Kubernetes Secrets for credentials
- Optional integration with Vault or Azure Key Vault
- Secrets mounted as environment variables or files

---

## 7. Monitoring & Auditing

- Prometheus for metrics
- Loki or Elasticsearch for logs
- Audit logs for API server and JupyterHub

---

## 8. Best Practices

- Enforce MFA on identity provider
- Rotate S3 credentials regularly
- Apply strict NetworkPolicies by default
- Use non‑privileged containers whenever possible
