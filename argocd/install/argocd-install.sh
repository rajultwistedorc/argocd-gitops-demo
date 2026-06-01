#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${ARGOCD_NAMESPACE:-argocd}"
VERSION="${ARGOCD_VERSION:-2.11.0}"

echo "Creating namespace $NAMESPACE"
kubectl create namespace "$NAMESPACE" --dry-run=client -o yaml | kubectl apply -f -

echo "Installing Argo CD $VERSION"
kubectl apply -n "$NAMESPACE" -f "https://raw.githubusercontent.com/argoproj/argo-cd/v${VERSION}/manifests/install.yaml"

echo "Waiting for server..."
kubectl -n "$NAMESPACE" rollout status deployment/argocd-server --timeout=300s

echo "Initial admin password:"
kubectl -n "$NAMESPACE" get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d
echo ""

echo "Port-forward: kubectl -n $NAMESPACE port-forward svc/argocd-server 8080:443"
