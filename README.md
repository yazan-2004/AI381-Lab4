# AI381 Lab 4 – Terraform Infrastructure

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform.

The project uses the Terraform Local Provider to create and manage a local file as a demonstration of infrastructure provisioning without requiring an Azure subscription.

## Technologies Used

- Terraform 1.17.2
- HashiCorp Local Provider
- Git and GitHub
- GitHub Actions
- Checkov Security Scanner

## Project Structure

```text
AI381-Lab4/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── .gitignore
├── .terraform.lock.hcl
├── main.tf
└── README.md
```

## Terraform Resources

The project defines one resource:

- `local_file.lab_info`: Creates a file named `lab-info.txt` containing project information.

## How to Run

Initialize Terraform:

```bash
terraform init
```

Format the configuration:

```bash
terraform fmt
```

Validate the configuration:

```bash
terraform validate
```

Preview the changes:

```bash
terraform plan
```

Apply the configuration:

```bash
terraform apply
```

Destroy the resource:

```bash
terraform destroy
```

## Continuous Integration and Security

GitHub Actions automatically runs the following checks on pushes and pull requests to the main branch:

1. Terraform formatting check.
2. Terraform initialization.
3. Terraform validation.
4. Checkov security scan.

## Deployment Scope

This is a local Terraform demonstration. It does not provision Azure resources or perform a cloud deployment.

## Conclusion

This project demonstrates the basic Terraform Infrastructure as Code workflow, including initialization, validation, planning, applying, and destroying resources, together with automated CI and security scanning.