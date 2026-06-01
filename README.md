# Argo CD GitOps Demo

App of Apps pattern with Helm-based webapp deployments for staging and production.

## GitOps flow

```text
Git (main) -> Argo CD -> Kubernetes
                |
         app-of-apps
           /        \
   staging app   production app
        |              |
   helm/webapp    helm/webapp
   values-staging values-production
```

## Sync policies

- **Automated sync** with prune and self-heal
- **CreateNamespace** enabled for target namespaces

## Setup

```bash
make install-argocd
kubectl apply -f apps/app-of-apps.yml
kubectl apply -f argocd/projects/project.yml
make sync
```

## License

MIT
