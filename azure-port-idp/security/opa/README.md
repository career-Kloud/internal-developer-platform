# OPA policy control

This example policy denies Kubernetes Deployments without CPU/memory limits and denies privileged containers.

Run locally with Conftest:
```bash
conftest test workloads/reference-service/helm/templates/deployment.yaml -p security/opa
```

Helm templates must be rendered before policy evaluation:
```bash
helm template reference-api workloads/reference-service/helm > /tmp/rendered.yaml
conftest test /tmp/rendered.yaml -p security/opa
```

For production, use Gatekeeper or an equivalent admission integration, test policy exceptions, and manage policy bundles through reviewed Git changes.
