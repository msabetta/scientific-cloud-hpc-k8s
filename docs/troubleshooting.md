# Troubleshooting Guide

This guide provides solutions to common operational issues.

## GPU Issues
- Verify GPU Operator pods are running
- Check driver installation logs
- Confirm device plugin advertises GPU resources

## Volcano Scheduling Issues
- Ensure `minAvailable` matches the number of replicas
- Check queue capacity and priority tiers
- Inspect pod events for scheduling failures

## Spark S3 Access Issues
- Validate S3 endpoint configuration
- Confirm credentials in Kubernetes Secret
- Ensure required Hadoop AWS JARs are present

## JupyterHub Issues
- Validate proxy secret token
- Check PVC provisioning
- Inspect spawner logs for resource allocation errors
