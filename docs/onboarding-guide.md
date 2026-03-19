# User Onboarding Guide

This guide introduces new users to the HPC/AI platform and provides the
essential steps to begin running workloads.

## 1. Accessing the Platform

### 1.1 Authentication
Log in using your institutional account via the configured identity provider.

### 1.2 JupyterHub Access
Navigate to the JupyterHub URL and select a compute profile.

---

## 2. Storage Overview

- `/home` – persistent Ceph storage
- `/project` – shared BeeGFS storage
- `s3://datasets` – object storage for large datasets

---

## 3. Running Workloads

### 3.1 Jupyter Notebooks
- Select CPU or GPU profile
- Use conda or pip to install dependencies

### 3.2 MPI Jobs
Submit a Volcano job using the provided templates.

### 3.3 Spark Jobs
Submit a SparkApplication YAML or use `spark-submit`.

---

## 4. Best Practices for Users

- Store large datasets in S3
- Use BeeGFS for high‑throughput workloads
- Avoid running long jobs in JupyterHub
- Use version control for notebooks and scripts

---

## 5. Getting Help

- Slack/Teams support channel
- Documentation portal
- Email support for HPC administrators
