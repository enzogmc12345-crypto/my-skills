---
name: azure-compute
description: "Azure VM and VMSS router for recommendations, pricing, autoscale, orchestration, connectivity troubleshooting, capacity reservations, and Essential Machine Management. WHEN: Azure VM, VMSS, scale set, recommend, compare, server, website, burstable, lightweight, VM family, workload, GPU, learning, simulation, dev/test, backend, autoscale, load balancer, Flexible orchestration, Uniform orchestration, cost estimate, connect, refused, Linux, black screen, reset password, reach VM, port 3389, NSG, troubleshoot, capacity reservation, CRG, reserve VMs, guarantee capacity, pre-provision capacity, CRG association, CRG disassociation, essential machine management, EMM, machine enrollment."
license: MIT
metadata:
  author: Microsoft
  version: "2.4.2"
---

# Azure Compute Skill

Routes Azure VM requests to the appropriate workflow based on user intent.

## When to Use This Skill

Activate this skill when the user:
- Asks about Azure Virtual Machines (VMs) or VM Scale Sets (VMSS)
- Needs a workload-based recommendation for database, GPU, deep learning, HPC, web tier, or dev/test
- Wants to troubleshoot Azure VM connectivity issues (RDP/SSH failures, black screens, NSG/firewall issues)
- Asks about Capacity Reservation Groups (CRGs)
- Asks about Essential Machine Management (EMM)

## Routing

| Signal | Workflow |
|--------|---------|
| "recommend VM", "which VM", "VM size", "VM pricing", "VMSS", "scale set" | VM Recommender |
| "can't connect", "RDP", "SSH", "NSG blocking", "reset password", "black screen" | VM Troubleshooter |
| "capacity reservation", "CRG", "reserve capacity", "guarantee capacity" | Capacity Reservation |
| "essential machine management", "EMM", "machine enrollment" | Essential Machine Management |

**Routing rule:** Always read the matched workflow file before accessing any reference files.

## Workflows

| Workflow | Purpose |
|----------|---------|
| **VM Recommender** | Recommend VM sizes, VMSS, pricing using public APIs/docs |
| **VM Troubleshooter** | Diagnose and resolve VM connectivity failures (RDP/SSH) |
| **Capacity Reservation** | Create and manage Capacity Reservation Groups (CRGs) |
| **Essential Machine Management** | Enable and manage EMM for subscription-level VM onboarding |
