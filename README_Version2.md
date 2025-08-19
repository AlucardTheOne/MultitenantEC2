# Multitenant EC2 with Terraform (Nginx virtual hosts)

This example launches a single EC2 instance and configures Nginx to serve multiple tenant hostnames from one machine (basic multitenancy via virtual hosts).

## Prereqs

- Terraform >= 1.5
- AWS account and credentials (env vars or profile; do NOT put secrets in `.tf` files)
- An existing EC2 key pair if you want SSH access (`key_name`)

## Provide credentials to Terraform (choose one)

Option A: Environment variables

```bash
export AWS_ACCESS_KEY_ID=AKIA...
export AWS_SECRET_ACCESS_KEY=...
# Only if using temporary credentials:
export AWS_SESSION_TOKEN=...
export AWS_DEFAULT_REGION=us-east-1
```

Option B: Shared credentials/profile

`~/.aws/credentials`:
```ini
[my-profile]
aws_access_key_id=AKIA...
aws_secret_access_key=...
```

`~/.aws/config`:
```ini
[profile my-profile]
region=us-east-1
```

Then:
```bash
export AWS_PROFILE=my-profile
```

## Configure tenants

Edit `variables.tf` or set `-var='tenant_domains=["t1.example.com","t2.example.com"]'`.

## Deploy

```bash
terraform init
terraform apply
```

Outputs will show the instance public IP and DNS. Point your tenant domains' A records to the public IP.

## Cleanup

```bash
terraform destroy
```

## Notes

- This is a simple, single-EC2 demo. For stronger tenant isolation, consider per-tenant processes/containers, separate security groups, or even separate accounts.
- For HTTPS, attach an Application Load Balancer with ACM certificates per hostname and forward to this instance, or terminate TLS directly on the instance with certbot/ACME.