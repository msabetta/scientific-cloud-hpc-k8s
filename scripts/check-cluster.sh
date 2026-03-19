#!/bin/bash
#
# This script checks the status of the cluster components to ensure they are running correctly.
#
# Usage: ./check-cluster.sh
#
# It checks the GPU operator, Volcano, JupyterHub, and Spark Operator by verifying that all pods in their respective namespaces are in the "Running" or "Completed" state.
# If any component is not fully running, it will print an error message and exit with a non-zero status code.
# 
# Note: This script assumes that kubectl is configured to access the cluster and that the namespaces for each component are correctly set.

#strict-mode shell bash
set -e

echo "Checking cluster status..."   

# Check the status of each component by verifying that all pods in their respective namespaces are in the "Running" or "Completed" state. If any component is not fully running, print an error message and exit with a non-zero status code.
echo "Checking GPU operator..."

kubectl get pods -n gpu-operator --no-headers | grep -v "Running\|Completed" && echo "GPU operator is not fully running!" && exit 1

# Check Volcano, JupyterHub, and Spark Operator in the same way to ensure they are all running correctly.
echo "Checking Volcano..."

kubectl get pods -n volcano-system --no-headers | grep -v "Running\|Completed" && echo "Volcano is not fully running!" && exit 1

# Check JupyterHub and Spark Operator after checking the GPU operator and Volcano to ensure they can connect to the underlying infrastructure and schedule jobs correctly.
echo "Checking JupyterHub..."

kubectl get pods -n jupyterhub --no-headers | grep -v "Running\|Completed" && echo "JupyterHub is not fully running!" && exit 1

# Check Spark Operator after checking JupyterHub to ensure it can connect to the underlying infrastructure and schedule jobs correctly.
echo "Checking Spark Operator..."

kubectl get pods -n spark --no-headers | grep -v "Running\|Completed" && echo "Spark Operator is not fully running!" && exit 1

# If all checks pass, print a success message.
echo "All components are running successfully!"