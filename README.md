# Static Website on AWS with Terraform

This project creates a simple static website on AWS using Terraform.

Terraform creates:

- One VPC
- One public subnet
- An Internet Gateway
- A public route table
- A security group for HTTP and SSH
- One EC2 instance running Nginx
- One S3 bucket with versioning
- The local `index.html` file uploaded to S3
- A lifecycle rule for the S3 bucket
- An IAM Role so EC2 can read from S3

## Files

- `provider.tf` sets up Terraform and the AWS provider.
- `main.tf` contains the AWS resources.
- `variables.tf` declares the input variables.
- `terraform.tfvars` contains the values for the variables.
- `outputs.tf` shows useful values after deployment.
- `backend.tf` shows the remote state setup.
- `index.html` is uploaded to S3 and served by the EC2 public IP.
- `userdata.sh` installs Nginx, copies `index.html` from S3, and starts the website.

## How to Run

Initialize Terraform:

```bash
terraform init
```

Preview the changes:

```bash
terraform plan
```

Create the resources:

```bash
terraform apply
```

Show the outputs:

```bash
terraform output
```

Destroy the resources when finished:

```bash
terraform destroy
```

## Testing

After `terraform apply` finishes, copy the `website_url` output and open it in a browser.

To test the IAM Role, SSH into the EC2 instance and run:

```bash
aws s3 ls s3://sruthi-devops-project-bucket
```

This should work without adding AWS access keys to the EC2 instance.

## Notes

- SSH access is restricted to the IP address in `terraform.tfvars`.
- The S3 bucket blocks public access.
- Do not commit private key files like `sruthi_key.pem`.
