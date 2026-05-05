# Terraform Simulation

This folder shows the Infrastructure as Code part of the project.

It does not create real cloud resources. Instead, it uses Terraform to create a
local text file named `generated/deployment-notes.txt`. This is a safe and easy
way to show the idea of Terraform without needing AWS, Azure, or Google Cloud.

## Commands

Run these commands from the `infra` folder:

```powershell
terraform init
terraform plan
terraform apply
```

After `terraform apply`, Terraform creates:

```text
infra/generated/deployment-notes.txt
```

That file contains the application name, Docker image name, and local URL.

To remove the generated file:

```powershell
terraform destroy
```
