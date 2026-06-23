# Terraform Workspaces Demo

## Overview

This project demonstrates how Terraform Workspaces provide environment isolation by maintaining separate state files while using the same Terraform configuration.

The project was created to solve a limitation observed in the previous Multi-Environment (tfvars) project, where multiple environments shared the same state file and overwrote each other.

Using Terraform Workspaces, the same Terraform codebase can manage multiple environments independently.

---

## Objectives

This project demonstrates:

* Terraform Workspaces
* Workspace State Isolation
* Multiple Environments Using the Same Code
* Relationship Between tfvars and Workspaces
* Local Backend Workspace State Storage

---

## Project Structure

```text
terraform-workspace-demo

├── main.tf
├── variables.tf
├── outputs.tf

├── dev.tfvars
├── qa.tfvars
├── prod.tfvars

├── terraform.tfstate
└── terraform.tfstate.d
```

---

## Environment Configuration

### Development

```hcl
aws_region = "ap-south-1"
vpc_cidr   = "10.0.0.0/16"
vpc_name   = "dev-vpc"
```

### QA

```hcl
aws_region = "ap-south-1"
vpc_cidr   = "172.16.0.0/16"
vpc_name   = "qa-vpc"
```

### Production

```hcl
aws_region = "ap-south-1"
vpc_cidr   = "192.168.0.0/16"
vpc_name   = "prod-vpc"
```

---

## Workspace Creation

Create workspaces:

```bash
terraform workspace new dev

terraform workspace new qa

terraform workspace new prod
```

List workspaces:

```bash
terraform workspace list
```

Example:

```text
default
dev
qa
prod
```

Switch workspace:

```bash
terraform workspace select dev
```

---

## Deployments

### Development

```bash
terraform workspace select dev

terraform apply -var-file="dev.tfvars"
```

### QA

```bash
terraform workspace select qa

terraform apply -var-file="qa.tfvars"
```

### Production

```bash
terraform workspace select prod

terraform apply -var-file="prod.tfvars"
```

---

## Local Workspace State Storage

Terraform automatically creates:

```text
terraform.tfstate.d

├── dev
│   └── terraform.tfstate

├── qa
│   └── terraform.tfstate

└── prod
    └── terraform.tfstate
```

Each workspace receives its own independent state file.

The default workspace uses:

```text
terraform.tfstate
```

located in the project root.

---

## Important Takeaway

A key observation from this project is that Terraform commands are always executed from the project root directory.

Example:

```bash
terraform apply -var-file="dev.tfvars"
```

is executed from:

```text
terraform-workspace-demo
```

Terraform internally determines the active workspace and automatically stores state in:

```text
terraform.tfstate.d/dev/terraform.tfstate
```

Similarly:

```text
qa workspace
```

uses:

```text
terraform.tfstate.d/qa/terraform.tfstate
```

and:

```text
prod workspace
```

## Terraform Concepts Demonstrated

* Terraform Workspaces
* State Isolation
* Local Backend State Storage
* Environment Management
* Workspace Selection
* tfvars Integration
* Infrastructure as Code (IaC)

---

## Cleanup

Destroy Development:

```bash
terraform workspace select dev

terraform destroy -var-file="dev.tfvars"
```

Destroy QA:

```bash
terraform workspace select qa

terraform destroy -var-file="qa.tfvars"
```

Destroy Production:

```bash
terraform workspace select prod

terraform destroy -var-file="prod.tfvars"
```
