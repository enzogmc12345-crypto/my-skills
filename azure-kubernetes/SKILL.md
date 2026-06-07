---
name: azure-kubernetes
license: MIT
metadata:
  author: Microsoft
  version: "1.1.4"
description: "Plan, create, and configure production-ready Azure Kubernetes Service (AKS) clusters. Covers Day-0 checklist, SKU selection (Automatic vs Standard), networking options (private API server, Azure CNI Overlay, egress configuration), security, and operations (autoscaling, upgrade strategy, cost analysis). WHEN: create AKS environment, provision AKS, enable AKS observability, design AKS networking, choose AKS SKU, secure AKS, optimize AKS, AKS spot nodes, AKS cluster-autoscaler, rightsize AKS pod, pod rightsizing, over-provisioned AKS pod, pod resource requests and limits, Vertical Pod Autoscaler, VPA recommendations."
---

# Azure Kubernetes Service

## Quick Reference
| Property | Value |
|----------|-------|
| Best for | AKS cluster planning and Day-0 decisions |
| MCP Tools | `mcp_azure_mcp_aks` |
| CLI | `az aks create`, `az aks show`, `kubectl get`, `kubectl describe` |

## When to Use This Skill

- Create a new AKS cluster
- Plan AKS cluster configuration for production workloads
- Design AKS networking (API server access, pod IP model, egress)
- Configure AKS identity and secrets management
- Define AKS upgrade and patching strategy
- Understand AKS Automatic vs Standard SKU differences

## Rules
1. Start with the user's requirements for provisioning compute, networking, security, and other settings.
2. Determine if AKS Automatic or Standard SKU is more appropriate. Default to AKS Automatic unless specific customizations are required.
3. Document decisions and rationale, especially for Day-0 decisions that are hard to change later.

## Workflow

### 1. Cluster Type
- **AKS Automatic** (default): Best for most production workloads, pre-configured best practices
- **AKS Standard**: Use if you need full control over environment configuration

### 2. Networking (Key Day-0 Decisions)

**Pod IP Model:**
- **Azure CNI Overlay** (recommended): pod IPs from private overlay range, scales to large environments
- **Azure CNI (VNet-routable)**: pod IPs directly from VNet, use when pods must be directly addressable

**Dataplane:**
- **Azure CNI powered by Cilium** (recommended): eBPF-based for high-performance packet processing

**Ingress:**
- **App Routing addon with Gateway API** — recommended default for HTTP/HTTPS workloads

### 3. Security
- Use **Microsoft Entra ID** everywhere. Avoid static credentials.
- Azure Key Vault via **Secrets Store CSI Driver** for secrets
- Enable **Azure Policy** + **Deployment Safeguards**
- Allow only signed, policy-approved images

### 4. Observability
- Use Managed Prometheus and Container Insights with Grafana
- Enable Diagnostic Settings to collect control plane logs and audit logs

### 5. Upgrades & Patching
- Configure **Maintenance Windows** for controlled upgrade timing
- Enable **auto-upgrades** for control plane and node OS
- Use **AKS Fleet Manager** for staged rollout across test to production environments

### 6. Node Pools & Compute
- **Dedicated system node pool**: At least 2 nodes, tainted for system workloads only
- Enable **Node Auto Provisioning (NAP)** for cost savings
- Use **latest generation SKUs (v5/v6)**
- **Avoid B-series VMs** — burstable SKUs cause performance/reliability issues
- Deploy across **3 Availability Zones**

### 7. Cost Controls
- Use **Spot node pools** for batch/interruptible workloads (up to 90% savings)
- **Stop/Start** dev/test clusters: `az aks stop/start`

## Guardrails
- Do not request or output secrets (tokens, keys)
- If requirements are ambiguous for day-0 critical decisions, ask clarifying questions
- Do not promise zero downtime; advise workload safeguards (PDBs, probes, replicas)
