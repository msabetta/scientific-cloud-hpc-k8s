# S3 / MinIO Integration

S3-compatible object storage is used for dataset distribution, Spark I/O,
and model checkpointing.

## Features
- S3A connector for Spark
- Access via Kubernetes Secrets
- High throughput for analytical workloads

## Example Files
- `spark-s3-read.yaml`
- `input.csv`

## Security
Credentials are injected via environment variables sourced from Secrets.
