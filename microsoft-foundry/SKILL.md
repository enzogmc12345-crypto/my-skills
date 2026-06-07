---
name: microsoft-foundry
description: "Deploy, evaluate, fine-tune, and manage Foundry agents end-to-end: Docker build, ACR push, hosted/prompt agent create, batch eval, continuous eval, prompt optimizer, Agent Optimizer scaffold, agent.yaml, dataset curation from traces, model fine-tuning (SFT/DPO/RFT). USE FOR: deploy agent, hosted agent, create agent, add tool to agent, invoke agent, evaluate agent, continuous eval, continuous monitoring, optimize prompt, improve prompt, optimize agent instructions, agent optimizer, deploy model, Foundry project, RBAC, role assignment, permissions, quota, capacity, region, troubleshoot agent, deployment failure, AI Services, create Foundry resource, provision, knowledge index, customize deployment, onboard, availability, fine-tune, SFT, DPO, RFT, training-data, grader, distillation, fine-tuned model, large file upload. DO NOT USE FOR: Azure Functions, App Service, general Azure deploy (use azure-deploy), general Azure prep (use azure-prepare)."
license: MIT
metadata:
  author: Microsoft
  version: "1.1.24"
---

# Microsoft Foundry Skill

This skill helps developers work with Microsoft Foundry resources, covering model discovery and deployment, complete dev lifecycle of AI agent, evaluation workflows, and troubleshooting.

## Pre-Execution Requirements

> **MANDATORY: Before executing ANY workflow, you MUST first call the Azure MCP `foundry` tool and inspect the available Foundry MCP tools and related parameters.**

## Sub-Skills

This skill includes specialized sub-skills for specific workflows:

| Sub-Skill | When to Use |
|-----------|-------------|
| **deploy** | Containerize, build, push to ACR, create/update/clone agent deployments |
| **invoke** | Send messages to an agent, single or multi-turn conversations |
| **observe** | Evaluate agent quality, run batch evals, analyze failures, optimize prompts |
| **trace** | Query traces, analyze latency/failures |
| **troubleshoot** | View hosted agent logs, query telemetry, diagnose failures |
| **create** | Create new hosted agent applications |
| **agent-optimizer** | Make existing Python hosted-agent code optimization-ready |
| **eval-datasets** | Harvest production traces into evaluation datasets |
| **project/create** | Creating a new Azure AI Foundry project |
| **resource/create** | Creating Azure AI Services multi-service resource |
| **private-network** | Deploy Foundry with VNet isolation |
| **models/deploy-model** | Unified model deployment with intelligent routing |
| **quota** | Managing quotas and capacity |
| **rbac** | Managing RBAC permissions, role assignments, managed identities |
| **finetuning** | Fine-tune models — SFT distillation, DPO preference optimization, RFT |

## Infrastructure Lifecycle

| User Intent | Workflow |
|-------------|---------|
| Create Foundry project (public) | project/create |
| Create bare Foundry resource | resource/create |
| Set up Foundry with VNet isolation | private-network |

## Agent Development Lifecycle

| User Intent | Workflow |
|-------------|----------|
| Create a new agent from scratch | create → deploy → invoke |
| Optimize existing Python hosted agent | agent-optimizer |
| Deploy an agent | deploy → invoke → observe |
| Evaluate and optimize agent | observe |
| Troubleshoot an agent issue | invoke → troubleshoot |

## Tool Usage Conventions

- Use the `ask_user` or `askQuestions` tool whenever collecting information from the user
- Prefer Azure MCP tools over direct CLI commands when available
- Reference official Microsoft documentation URLs instead of embedding CLI command syntax

## Additional Resources

- [Foundry Hosted Agents](https://learn.microsoft.com/azure/ai-foundry/agents/concepts/hosted-agents?view=foundry)
- [Foundry Agent Runtime Components](https://learn.microsoft.com/azure/ai-foundry/agents/concepts/runtime-components?view=foundry)
