# OpenClaw Azure VM — Deployment Guide

Deploys an Ubuntu 22.04 VM in Azure Singapore region using OpenTofu.

| Spec | Value |
|---|---|
| Region | Southeast Asia (Singapore) |
| VM Size | Standard_F4s_v2 (4 vCPU, 8 GiB RAM) |
| OS | Ubuntu 22.04 LTS |
| OS Disk | 64 GB Premium SSD |
| Access | SSH key only, restricted to your IP |

---

## Prerequisites

Ensure the following tools are installed before proceeding:

- [OpenTofu](https://opentofu.org/docs/intro/install/) >= 1.6.0
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) >= 2.50
- An SSH key pair at `~/.ssh/id_rsa` / `~/.ssh/id_rsa.pub`

To generate an SSH key pair if you don't have one:

```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa
```

---

## Step 1 — Login to Azure

```bash
az login
```

Verify you are using the correct subscription:

```bash
az account show
```

To switch subscriptions if needed:

```bash
az account set --subscription "<SUBSCRIPTION_ID>"
```

---

## Step 2 — Configure Your IP

Your IP is already set in `terraform.tfvars`. If your IP changes, update it:

```bash
# Check your current public IP
curl ifconfig.me
```

Edit `terraform.tfvars`:

```hcl
allowed_ip = "YOUR_NEW_IP/32"
```

---

## Step 3 — Initialise OpenTofu

```bash
cd infra
tofu init
```

Expected output: `OpenTofu has been successfully initialized!`

---

## Step 4 — Preview the Plan

```bash
tofu plan
```

Review the resources that will be created:
- Resource Group: `rg-openclaw`
- Virtual Network + Subnet
- Network Security Group (SSH locked to your IP)
- Public IP
- Network Interface
- Linux VM

---

## Step 5 — Deploy

```bash
tofu apply
```

Type `yes` when prompted. Deployment takes approximately 2–3 minutes.

On completion, the outputs will display:

```
Outputs:

vm_public_ip       = "x.x.x.x"
ssh_command        = "ssh azureuser@x.x.x.x"
resource_group_name = "rg-openclaw"
```

---

## Step 6 — Connect to the VM

Use the SSH command from the outputs:

```bash
ssh azureuser@<vm_public_ip>
```

Or retrieve the outputs again at any time:

```bash
tofu output
```

---

## Step 7 — Install OpenClaw

Once connected to the VM, proceed with the OpenClaw installation.

---

## Teardown

To destroy all resources and stop incurring costs:

```bash
tofu destroy
```

Type `yes` when prompted. This will delete all resources in `rg-openclaw`.

---

## Troubleshooting

**SSH connection refused / timeout**
- Your IP may have changed. Update `allowed_ip` in `terraform.tfvars` and run `tofu apply` again.
- Confirm the NSG rule: Azure Portal → `nsg-openclaw` → Inbound security rules.

**`tofu init` fails**
- Ensure you have an active internet connection and OpenTofu >= 1.6.0.

**`az login` fails**
- Ensure Azure CLI is installed and you have an active Azure account with an active subscription.
