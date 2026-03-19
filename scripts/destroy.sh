#!/bin/bash
# This script destroys the HPC cluster components in a specific order to ensure a clean teardown.
# Usage: ./destroy.sh
# It uninstalls JupyterHub and Spark Operator using Helm, and then deletes the Volcano and GPU operator resources using kubectl. Finally, it deletes the base resources.
# Note: This script assumes that kubectl and Helm are configured to access the cluster and that the namespaces for each component are correctly set. It also uses "|| true" to ignore errors if a component is already deleted
# to ensure that the script continues executing even if some components are not found.
# The script will print the progress of each step and a final message upon completion.

# Pattern importanti
#
# 1. Ordine di distruzione (dipendenze)
# 
# L'ordine è critico e inverso rispetto all'installazione:

# Installazione:    Base → GPU → Volcano → Spark → JupyterHub
# Distruzione:      JupyterHub → Spark → Volcano → GPU → Base
#
# Perché?
#
# - Non puoi eliminare un namespace se ci sono Pod in esecuzione
# - Non puoi eliminare CRD (Custom Resource Definition) se esistono ancora risorse custom (es. SparkApplication)
# - L'operatore GPU deve essere rimosso prima di togliere i driver dai nodi
#
# 2. Idempotenza con || true
# Ogni comando ha || true alla fine:

# - Se la risorsa è già stata eliminata (o non esiste), il comando fallisce con exit code ≠ 0
# - Senza || true, set -e bloccherebbe lo script
# - Con `|| true**, lo script continua serenamente ("tanto è già fatto")
# 
# 3. Namespace isolati
# Ogni componente ha il suo namespace:

# - jupyterhub → per i notebook utente
# - spark → per l'operatore Spark (i job stessi girano in namespace diversi o effimeri)
# - volcano-system (tipicamente) → per lo scheduler HPC


# Cosa NON fa questo script
# 1) Non elimina i volumi persistenti (PVC) → I dati utente in JupyterHub potrebbero sopravvivere
# 2) Non elimina i log → I log in Elasticsearch/Loki (se presenti) restano
# 3) Non rimuove le immagini Docker → Le immagini restano nei nodi worker fino a garbage collection
# 4) Non elimina CRD → Se lo Spark Operator ha creato CRD (SparkApplication), potrebbero restare nel cluster (richiedono kubectl delete crd sparkapplications.sparkoperator.k8s.io)


#strict-mode shell bash
set -e

echo "[1/5] Destroying JupyterHub..."
helm uninstall jhub --namespace jupyterhub || true 

echo "[2/5] Destroying Spark Operator..."
helm uninstall spark --namespace spark || true 

echo "[3/5] Destroying Volcano..."
kubectl delete -f k8s/hpc/volcano/ || true

echo "[4/5] Destroying GPU operator..."
kubectl delete -f k8s/gpu/ || true

echo "[5/5] Destroying base..."
kubectl delete -k k8s/base/ || true 

echo "Destroy completato."