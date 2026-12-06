deploy_new() {
  # deploy_new [g3|minix] project [apply|plan|destroy] [terraform-options...]
  TARGET=$1
  PROJECT=$2
  ACTION=$3
  shift 3

  terraform init \
    -backend-config="envs/${TARGET}/${PROJECT}.backend.hcl" \
    -reconfigure

  terraform "${ACTION}" \
    -var-file="envs/${TARGET}/${PROJECT}.tfvars" \
    -var-file="envs/${TARGET}/commons.tfvars" \
    "$@"
}

