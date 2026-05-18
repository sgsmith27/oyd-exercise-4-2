# Exercise 4.2 — Orders Service Remote State Migration

Curso: Optimizaciones y Desempeño — Cloud Deployment Automation

## Objetivo

Migrar un workspace Terraform desde estado local hacia un backend remoto en S3 con locking mediante DynamoDB.

## Backend remoto

- S3 bucket: `sgsmith27-orders-tfstate`
- State key: `orders/terraform.tfstate`
- Lock table: `sgsmith27-orders-locks`
- Encryption: enabled

## Comandos principales

```bash
terraform init
terraform apply -var-file=terraform.tfvars
terraform state list
aws s3 ls s3://sgsmith27-orders-tfstate/orders/
```

## Evidence 
### Remote State List

```bash
aws_s3_bucket.order_attachments

```

### S3 state object

```bash
2026-05-17 23:21:45       2969 terraform.tfstate

```
### Lock contention
![Lock Contention](/evidence/contention.PNG)


## Autor
Sergio Geovany García Smith

Carnet 25008130