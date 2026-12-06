# Azure Multi-Region Landing Zone (India & USA)

[![Terraform](https://img.shields.io/badge/Terraform-1.9%2B-623CE4?style=flat-square&logo=terraform)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/Azure-Multi--Region-0078D4?style=flat-square&logo=microsoftazure)](https://azure.microsoft.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)

Modular Terraform Infrastructure-as-Code (IaC) implementing an enterprise **Multi-Region (India & USA)** 3-Tier Azure Landing Zone with **Azure Front Door**, **Application Gateway (WAF)**, **Azure Firewall**, **VPN Gateway**, **Azure Bastion**, **Azure Key Vault**, **Internal Load Balancers**, and **NSG-isolated Subnets**.

## Architecture Overview

```mermaid
graph TD
    Users["Global Users"] --> AFD["Azure Front Door"]
    AFD --> AGW_IN["App Gateway WAF (India)"]
    AFD --> AGW_US["App Gateway WAF (USA)"]

    subgraph India["India Region VNet"]
        AGW_IN --> FE_IN["Frontend Subnet (NSG) - 2x Frontend VMs"]
        FE_IN --> ILB_IN["Internal Load Balancer"]
        ILB_IN --> BE_IN["Backend Subnet (NSG) - 2x Backend VMs"]
        BE_IN --> DB_IN["Database Subnet (NSG) - Database VM"]
        BAS_IN["Bastion Subnet - Azure Bastion"] --> BE_IN
        BAS_IN --> DB_IN
        KV_IN["Azure Key Vault"]
        SA_IN["Storage Account"]
    end

    subgraph USA["USA Region VNet"]
        AGW_US --> FE_US["Frontend Subnet (NSG) - 2x Frontend VMs"]
        FE_US --> ILB_US["Internal Load Balancer"]
        ILB_US --> BE_US["Backend Subnet (NSG) - 2x Backend VMs"]
        BE_US --> DB_US["Database Subnet (NSG) - Database VM"]
        BAS_US["Bastion Subnet - Azure Bastion"] --> BE_US
        BAS_US --> DB_US
        KV_US["Azure Key Vault"]
    end

    Admin["Administrator"] --> BAS_IN
    Admin --> BAS_US
```

## Repository Structure

```text
azure-multiregion-landing-zone/
├── modules/
│   ├── network/          # VNet, Subnets (Frontend, Backend, DB, Bastion), NSGs, ILB, App Gateway WAF, Firewall, VPN
│   ├── security/         # Azure Key Vault, Azure Policy assignments, RBAC
│   └── compute/          # Frontend, Backend, and Database VM scale/availability sets
├── environments/
│   ├── dev/              # Development environment tfvars.example
│   ├── uat/              # UAT environment tfvars.example
│   └── prod/             # Production multi-region (India + USA) root module
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```bash
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```
