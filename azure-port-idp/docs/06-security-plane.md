# 6. Security Plane

The security products in the supplied architecture remain unchanged.

- **Okta:** SSO for Port and workforce identity. Use MFA, group-based roles and least privilege. Azure resource access remains governed by Microsoft Entra ID RBAC and AKS RBAC.
- **HCP Vault:** central secrets store. Use Kubernetes auth or workload identity integration; give each service narrow secret paths and policies.
- **Sourcegraph:** repository indexing and code intelligence.
- **OPA:** Conftest policy checks in CI and Gatekeeper/admission controls in AKS.
- **Prisma Cloud:** Azure subscription onboarding, cloud posture and runtime/network security.
- **SentinelOne:** deploy only the vendor-supported agent/protection method for the selected AKS node OS and runtime.

## Azure-native security foundations

The code also uses:
- Managed identities rather than service principal passwords for Azure workloads.
- GitHub OIDC federation instead of stored Azure client secrets.
- AKS Workload Identity and OIDC issuer.
- ACR admin account disabled.
- PostgreSQL private VNet integration.
- Private AKS option for staging/production.
- Azure Policy integration.
- Log Analytics diagnostics.

Further production work should add Key Vault, Defender for Cloud, Azure Firewall, private endpoints, diagnostic settings, centralized policy initiatives, Azure RBAC PIM and a hardened landing zone.
