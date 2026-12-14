# 1. Internal Developer Platform concepts

An Internal Developer Platform (IDP) is an internal product that turns common engineering workflows into secure self-service capabilities. Port is the portal, not the whole platform.

The portal presents capabilities; GitHub stores source and desired state; GitHub Actions validates and packages; Terraform provisions cloud resources; Azure Container Registry stores OCI images; AKS runs workloads; and the observability/security planes provide feedback and guardrails.

## Planes in the supplied architecture

- Developer and Control Plane: tools developers use to author, request and manage software.
- Integration and Delivery Plane: source integration, CI, registry, orchestration and CD.
- Resource Plane: runtime, data, DNS and messaging resources.
- Observability Plane: monitoring, logging, cost allocation and incident response.
- Security Plane: code analysis, secrets, identity, policy and runtime/network protection.

## Guided tutorial

1. Pick a service you want a team to create.
2. Map each manual provisioning step to a platform capability.
3. Decide which actions are self-service and which require approval.
4. Define ownership, service metadata, operational standards and SLOs.
5. Build one paved road before supporting multiple languages.

## Reading

- https://port.io/docs/overview/what-is-port/
- https://googlecloudplatform.github.io/platform-engineering/
- https://dora.dev/
