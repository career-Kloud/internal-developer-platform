# 5. Integration and Delivery Plane

## GitHub and GitHub Actions

GitHub stores application source, Terraform and deployment configuration. Protect branches, require reviewed pull requests and use GitHub Environments for promotion approvals.

The sample pipelines use `azure/login@v2` with GitHub OIDC. Configure a Microsoft Entra application/service principal federated credential whose subject matches the GitHub repository and environment. Grant only required Azure roles.

## Azure Container Registry

ACR stores OCI images. The Terraform foundation disables the registry admin account. GitHub Actions authenticates using Entra workload federation and pushes images. AKS kubelet identity receives `AcrPull`.

For production, use Premium ACR with Private Link, private DNS, geo-replication where required, retention policies, content trust/signing and Defender vulnerability scanning.

## Platform Orchestrator

The logical orchestrator is implemented as:
- Port self-service actions and workflows.
- A controlled webhook/dispatch bridge.
- GitHub Actions for CI and approved automation.
- Terraform for infrastructure changes.
- GitOps/Helm for AKS deployment.
- Service Bus for asynchronous lifecycle events.

Port must not hold subscription Owner credentials. Use narrowly scoped automation identities and protected GitHub Environments.
