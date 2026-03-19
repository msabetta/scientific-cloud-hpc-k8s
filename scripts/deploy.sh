#!/bin/bash
# This script deploys the HPC cluster components in a specific order to ensure a successful setup.
# Usage: ./deploy.sh
# It applies the base resources, deploys the GPU operator and Volcano using kubectl, and
# then deploys JupyterHub and Spark Operator using Helm. Finally, it prints a completion message.
# Note: This script assumes that kubectl and Helm are configured to access the cluster and that
# the namespaces for each component are correctly set.
# The script will print the progress of each step and a final message upon completion.
# The script uses "set -e" to exit immediately if any command exits with a non-zero status, ensuring that any deployment issues are caught early.
# The script also assumes that the necessary Helm repositories for JupyterHub and Spark Operator are already added to the Helm configuration. If not, you may need to add them using "helm repo add" before running this script.
# The deployment order is important to ensure that dependencies are met. For example, the base resources should be deployed first, followed by the GPU operator and Volcano, which are prerequisites for JupyterHub and Spark Operator. This ensures that when JupyterHub and Spark Operator are deployed, they can successfully connect to the underlying infrastructure provided by the GPU operator and Volcano.
# The script also assumes that the configuration files for JupyterHub and Spark Operator are correctly set up in the specified paths (k8s/jupyterhub/config.yaml and k8s/spark/spark-operator-values.yaml) to ensure that they are deployed with the desired settings. If there are any issues with the configuration files, the deployment may fail, and the script will exit with an error message indicating the problem.

#strict-mode shell bash
set -e

# Deploy the HPC cluster components in the correct order
echo "[1/5] Deploy base..."
kubectl apply -k k8s/base/

# Deploy GPU operator and Volcano before JupyterHub and Spark Operator to ensure dependencies are met
echo "[2/5] Deploy GPU operator..."
kubectl apply -f k8s/gpu/

# Deploy Volcano before JupyterHub and Spark Operator to ensure it is available for scheduling jobs
echo "[3/5] Deploy Volcano..."
kubectl apply -f k8s/hpc/volcano/

# Deploy JupyterHub and Spark Operator after GPU operator and Volcano to ensure they can connect to the underlying infrastructure
echo "[4/5] Deploy JupyterHub..."
helm upgrade --install jhub jupyterhub/jupyterhub -f k8s/jupyterhub/config.yaml

# Deploy Spark Operator after JupyterHub to ensure it can connect to the underlying infrastructure and schedule jobs correctly
echo "[5/5] Deploy Spark Operator..."
helm upgrade --install spark spark-operator/spark-operator -f k8s/spark/spark-operator-values.yaml

# After deploying all components, print a completion message
echo "Deploy completato."
