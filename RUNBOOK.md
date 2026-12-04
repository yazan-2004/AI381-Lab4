# AI381 Lab 4 – Runbook

## 1. Purpose

This runbook explains how to initialize, validate, apply, verify, and destroy the local Terraform demonstration.

## 2. Prerequisites

- Windows, Linux, or macOS
- Terraform CLI 1.9 or later
- Git

## 3. Setup

Clone the repository:

```bash
git clone https://github.com/yazan-2004/AI381-Lab4.git
cd AI381-Lab4
```

Initialize Terraform:

```bash
terraform init
```

## 4. Validation

Format the Terraform files:

```bash
terraform fmt
```

Validate the configuration:

```bash
terraform validate
```

Preview the infrastructure changes:

```bash
terraform plan
```

## 5. Apply

Create the local resource:

```bash
terraform apply
```

Type `yes` when prompted.

Verify that the file was created:

```bash
Get-Content .\lab-info.txt
```

## 6. Destroy

Remove the resource:

```bash
terraform destroy
```

Type `yes` when prompted.

Verify that the file no longer exists:

```powershell
Test-Path .\lab-info.txt
```

Expected output:

```text
False
```

## 7. Troubleshooting

### Terraform command not found

Restart the terminal after installing Terraform and run:

```bash
terraform version
```

### Terraform initialization fails

Check your internet connection and run:

```bash
terraform init
```

### Configuration validation fails

Run:

```bash
terraform fmt
terraform validate
```

Review any reported errors in `main.tf`.

## 8. CI Checks

GitHub Actions runs Terraform formatting, initialization, validation, and Checkov security scanning on pushes and pull requests targeting the main branch.

Repository:
https://github.com/yazan-2004/AI381-Lab4

## 9. Scope Limitation

This runbook describes the local Terraform demonstration. It does not describe an Azure deployment.
