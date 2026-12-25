#!/usr/bin/env bash
# Run the scenarios the course videos show and save the exact terminal output.
# Used by .github/workflows/course-capture.yml. Output goes to $1 (default ./capture).
# Every scenario runs in a temporary copy of the lab, so the repository is untouched.
set -uo pipefail
COURSE="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$(mkdir -p "${1:-capture}" && cd "${1:-capture}" && pwd)"
export TF_INPUT=1  # no TF_IN_AUTOMATION: capture exactly what a learner sees

copy() { local d; d="$(mktemp -d)"; cp -r "$COURSE/$1/$2/." "$d/"; echo "$d"; }
# rec <file> <command...>: print the prompt and the command, then its output and exit code
rec() { local f="$OUT/$1"; shift; mkdir -p "$(dirname "$f")"; { echo "\$ $*"; "$@" 2>&1; echo "[exit $?]"; echo; } >> "$f"; }
yes_rec() { local f="$OUT/$1"; shift; mkdir -p "$(dirname "$f")"; { echo "\$ $* (typed: yes)"; echo yes | "$@" 2>&1; echo "[exit $?]"; echo; } >> "$f"; }

{ terraform version; echo; tofu version; } > "$OUT/versions.txt" 2>&1

# 0.3
d=$(copy 00-3-setup start); cd "$d"
rec 00-3/version.txt terraform version
rec 00-3/version.txt tofu version
rec 00-3/init.txt terraform init -no-color
yes_rec 00-3/apply.txt terraform apply -no-color
yes_rec 00-3/destroy.txt terraform destroy -no-color

# 1.1
d=$(copy 01-1-what-is-iac start); cd "$d"
terraform init -no-color >/dev/null
yes_rec 01-1/apply.txt terraform apply -no-color
rm env/firewall.txt
rec 01-1/plan-after-delete.txt terraform plan -no-color
yes_rec 01-1/apply-restore.txt terraform apply -no-color
rec 01-1/plan-clean.txt terraform plan -no-color

# 1.2
d=$(copy 01-2-declarative start); cd "$d"
terraform init -no-color >/dev/null
rec 01-2/plan-create.txt terraform plan -no-color
terraform apply -auto-approve -no-color >/dev/null
sed -i 's/count    = 3/count    = 2/' main.tf
rec 01-2/plan-count-2.txt terraform plan -no-color

# 2.1
d=$(copy 02-1-providers start); cd "$d"
rec 02-1/init.txt terraform init -no-color
cp .terraform.lock.hcl "$OUT/02-1/lock-before.hcl"
sed -i 's/version = "~> 3.7.0"/version = "~> 3.7"/' main.tf
rec 02-1/init-plain.txt terraform init -no-color
rec 02-1/init-upgrade.txt terraform init -upgrade -no-color
cp .terraform.lock.hcl "$OUT/02-1/lock-after.hcl"

# 2.1 hook: a resource type removed in azurerm 5.0 (validate needs no Azure sign-in)
d=$(mktemp -d); cd "$d"
cat > main.tf <<'HCL'
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_app_service" "old" {
  name                = "app-lab-dev"
  location            = "swedencentral"
  resource_group_name = "rg-lab-dev"
  app_service_plan_id = "example"
}
HCL
terraform init -no-color >/dev/null
rec 02-1/removed-resource-type.txt terraform validate -no-color

# 2.2
d=$(copy 02-2-multiple-providers solution); cd "$d"
rec 02-2/init.txt terraform init -no-color
yes_rec 02-2/apply.txt terraform apply -no-color
grep -n '"provider"' terraform.tfstate > "$OUT/02-2/state-providers.txt"

# 2.3
d=$(copy 02-3-state start); cd "$d"
terraform init -no-color >/dev/null
yes_rec 02-3/apply.txt terraform apply -no-color
cp terraform.tfstate "$OUT/02-3/terraform.tfstate.json"
mv terraform.tfstate saved.tfstate
rec 02-3/plan-no-state.txt terraform plan -no-color
mv saved.tfstate terraform.tfstate
rec 02-3/plan-state-back.txt terraform plan -no-color
rec 02-3/state-list.txt terraform state list
rec 02-3/state-show.txt terraform state show -no-color random_pet.name
yes_rec 02-3/destroy.txt terraform destroy -no-color
ls -la > "$OUT/02-3/files-after-destroy.txt"

# 2.3 scene 4: a generated password is stored in state in plain text, even when marked sensitive.
# The password exists only on this throwaway runner and is destroyed right after; it is used for nothing.
d="$(mktemp -d)"; cd "$d"
cat > main.tf <<'TF'
terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7"
    }
  }
}

resource "random_password" "db" {
  length = 16
}

output "db_password" {
  value     = random_password.db.result
  sensitive = true
}
TF
terraform init -no-color >/dev/null
yes_rec 02-3/secret-apply.txt terraform apply -no-color
rec 02-3/secret-output.txt terraform output
rec 02-3/secret-state.txt jq '.resources[] | select(.type=="random_password") | .instances[0].attributes | {result, length, special}' terraform.tfstate
terraform destroy -auto-approve -no-color >/dev/null

# 3.1
d=$(copy 03-1-init-validate-fmt start); cd "$d"
rec 03-1/init.txt terraform init -no-color
rec 03-1/validate-error.txt terraform validate -no-color
sed -i 's/lenght/length/' main.tf
rec 03-1/validate-ok.txt terraform validate -no-color
rec 03-1/fmt-check-before.txt terraform fmt -check
rec 03-1/fmt.txt terraform fmt
rec 03-1/fmt-check-after.txt terraform fmt -check
python3 - <<'PY'
p='main.tf'; s=open(p).read()
s=s.replace('    local = {', '    null = {\n      source  = "hashicorp/null"\n      version = "~> 3.2"\n    }\n    local = {',1)
s+='\nresource "null_resource" "marker" {}\n'
open(p,'w').write(s)
PY
rec 03-1/plan-new-provider.txt terraform plan -no-color
rec 03-1/init-new-provider.txt terraform init -no-color

# 3.2
d=$(copy 03-2-reading-a-plan start); cd "$d"
terraform init -no-color >/dev/null
rec 03-2/plan-create.txt terraform plan -no-color
terraform apply -auto-approve -no-color >/dev/null
sed -i 's/input = "v1"/input = "v2"/' main.tf
rec 03-2/plan-update.txt terraform plan -no-color
terraform apply -auto-approve -no-color >/dev/null
sed -i 's/length = 2/length = 3/' main.tf
rec 03-2/plan-replace.txt terraform plan -no-color
terraform apply -auto-approve -no-color >/dev/null
rec 03-2/plan-destroy.txt terraform plan -destroy -no-color
sed -i 's/input = "v2"/input = "v3"/' main.tf
rec 03-2/plan-out.txt terraform plan -out=tfplan -no-color
rec 03-2/apply-saved.txt terraform apply -no-color tfplan
terraform destroy -auto-approve -no-color >/dev/null

# 3.3
d=$(copy 03-3-apply-destroy start); cd "$d"
terraform init -no-color >/dev/null
mkdir -p "$OUT/03-3"; { echo '$ terraform apply (typed: no)'; echo no | terraform apply -no-color 2>&1; echo "[exit $?]"; echo; } > "$OUT/03-3/apply-no.txt"
yes_rec 03-3/apply.txt terraform apply -no-color
sed -i 's/input = "v1"/input = "v2"/' main.tf
yes_rec 03-3/apply-change.txt terraform apply -no-color
yes_rec 03-3/destroy.txt terraform destroy -no-color
rec 03-3/state-list-after.txt terraform state list
rec 03-3/plan-destroy-after.txt terraform plan -destroy -no-color

echo "captured to $OUT"
