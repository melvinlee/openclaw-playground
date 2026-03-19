# 🦞 OpenClaw Playground

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenTofu](https://img.shields.io/badge/OpenTofu-%3E%3D1.6.0-7B42BC?logo=terraform)](https://opentofu.org)
[![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04%20LTS-E95420?logo=ubuntu)](https://ubuntu.com)
[![Last Commit](https://img.shields.io/github/last-commit/melvinlee/openclaw-playground)](https://github.com/melvinlee/openclaw-playground/commits/main)

A sandbox environment for running [OpenClaw](https://openclaw.ai) on an Azure VM.

## Repository Structure

```text
.
├── infra/          # OpenTofu infrastructure for Azure VM
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── versions.tf
│   ├── cloud-init.yaml
│   └── README.md
└── README.md
```

## What Gets Deployed

An Ubuntu 22.04 LTS VM in Azure Singapore region, automatically provisioned with:

- **Node.js 22** + **OpenClaw** (via cloud-init on first boot)
- SSH access restricted to your IP only
- Auto-shutdown at midnight SGT to save costs
- Boot diagnostics enabled for troubleshooting

| Spec | Value |
| --- | --- |
| Region | Southeast Asia (Singapore) |
| VM Size | Standard_F4s_v2 (4 vCPU, 8 GiB RAM) |
| OS | Ubuntu 22.04 LTS (latest) |
| OS Disk | 64 GB Premium SSD |

## Prerequisites

Install the following tools before deploying:

| Tool | Version | Install |
| --- | --- | --- |
| [OpenTofu](https://opentofu.org/docs/intro/install/) | >= 1.6.0 | `brew install opentofu` |
| [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) | >= 2.50 | `brew install azure-cli` |

Authenticate with Azure before running any `tofu` commands:

```bash
az login
az account show   # verify correct subscription
```

Generate an SSH key pair if you don't have one:

```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa
```

## Quick Start

See [infra/README.md](infra/README.md) for full deployment instructions.

```bash
cd infra
tofu init
tofu apply
```

## Cleanup

To destroy all Azure resources and stop incurring costs:

```bash
tofu destroy
```

Type `yes` when prompted. This permanently deletes the VM, networking, and all associated resources in `rg-openclaw`.
