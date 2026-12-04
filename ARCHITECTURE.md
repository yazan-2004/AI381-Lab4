# AI381 Lab 4 – Architecture Diagram

## System Architecture

```mermaid
flowchart TD
    A[Developer] --> B[Terraform Configuration]
    B --> C[Terraform CLI]
    C --> D[Local Provider]
    D --> E[Local File: lab-info.txt]

    A --> F[Git Repository]
    F --> G[GitHub Repository]
    G --> H[GitHub Actions]

    H --> I[Terraform Format Check]
    I --> J[Terraform Init]
    J --> K[Terraform Validate]
    K --> L[Checkov Security Scan]
```

## Architecture Explanation

1. The developer writes infrastructure configuration in `main.tf`.
2. Terraform CLI reads and processes the configuration.
3. The Local Provider creates the `lab-info.txt` file.
4. Git tracks project changes and commits.
5. GitHub stores the project repository.
6. GitHub Actions automatically runs validation and security checks.
7. Checkov scans the Terraform configuration for potential security issues.

## Deployment Scope

This architecture represents a local Infrastructure as Code demonstration. It does not include Azure or cloud deployment.