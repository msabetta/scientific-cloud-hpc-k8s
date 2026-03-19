# Spark Operator

The Spark Operator enables declarative submission and management of Spark
applications on Kubernetes.

## Capabilities
- CRD-based SparkApplication management
- Automatic driver/executor lifecycle
- Webhook validation and mutation
- Prometheus metrics integration

## Configuration Files
- `spark-operator.values.yaml`
- `spark-s3-read.yaml` (example S3 ingestion job)

## Storage Integration
- S3/MinIO via Hadoop S3A connector
- Optional GPU acceleration via RAPIDS
