#!/usr/bin/env bash
# deploy.sh g3|minix apply|plan|destroy
TARGET=$1
ACTION=$2

terraform init -backend-config="envs/${TARGET}.backend.hcl" -reconfigure
terraform ${ACTION} -var-file="envs/${TARGET}.tfvars"
