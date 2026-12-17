#!/usr/bin/env bash

clear

set -euo pipefail

# Working directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Load versions
source "${SCRIPT_DIR}/version.env"

# Configuration
NAMESPACE="ilba-argocd"
RELEASE_NAME="argocd"

echo "========================================"
echo " ILBA - ArgoCD Bootstrap"
echo "========================================"
echo "Namespace: ${NAMESPACE}"
echo "Chart version: ${CHART_VERSION}"
echo "ArgoCD version: ${ARGOCD_VERSION}"
echo "========================================"

# Configure Helm repository
helm repo add argo \
  https://argoproj.github.io/argo-helm \
  --force-update

helm repo update argo

# Install or upgrade ArgoCD
helm upgrade --install "${RELEASE_NAME}" argo/argo-cd \
  --namespace "${NAMESPACE}" \
  --create-namespace \
  --version "${CHART_VERSION}" \
  --values "${SCRIPT_DIR}/values.yaml" \
  --wait \
  --timeout 10m

echo "========================================"
echo " ArgoCD installation completed"
echo "========================================"

oc -n "${NAMESPACE}" get pods -o wide
oc -n "${NAMESPACE}" get route

echo "========================================"
echo " Apply cluster manifests"
echo "========================================"

oc apply -f "${SCRIPT_DIR}/argocd-repository-github.yaml"
oc apply -f "${SCRIPT_DIR}/argocd-console-link.yaml"
