.PHONY: install-argocd sync diff rollback

install-argocd:
	bash argocd/install/argocd-install.sh
	kubectl apply -f argocd/projects/project.yml

sync:
	argocd app sync app-of-apps
	argocd app sync webapp-staging
	argocd app sync webapp-production

diff:
	argocd app diff webapp-staging || true
	argocd app diff webapp-production || true

rollback:
	argocd app rollback webapp-production
