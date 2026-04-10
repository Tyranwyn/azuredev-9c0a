#!/bin/sh

pip install -r requirements.txt --user

# Set version (optional)
TERRAFORM_VERSION=1.14.8

# Install dependencies (only if needed)
# For Alpine: apk add --no-cache wget unzip
# For scratch/minimal: ensure wget or curl exists

# Download Terraform
wget https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip

# Unzip
unzip terraform_${TERRAFORM_VERSION}_linux_amd64.zip

# Verify
./terraform version