# 0.3 Set up your environment

Video: Terraform course, lesson 0.3 (link added when published)

## Goal
After this lab you know that Terraform, OpenTofu, the Azure CLI, Git and VS Code are installed and working, and you have run your first `init`, `apply` and `destroy`.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later (replace `terraform` with `tofu`)
- Nothing else: this lab runs on your machine, with no cloud account.

Cost: free. Time: about 20 minutes.

Install the tools first, following the video. The commands are below.

**Windows (PowerShell or Windows Terminal, not as administrator; choose Yes if Windows asks for permission):**
```powershell
winget install --exact --id Hashicorp.Terraform
winget install --exact --id OpenTofu.Tofu
winget install --exact --id Microsoft.AzureCLI
winget install --exact --id Git.Git
winget install --exact --id Microsoft.VisualStudioCode
```
If `winget` is not found, install "App Installer" from the Microsoft Store. The Hashicorp.Terraform and Git.Git packages are community-maintained winget packages; you can also download Terraform from https://developer.hashicorp.com/terraform/install and Git from https://git-scm.com.

**macOS (Homebrew, https://brew.sh):**
If you are installing Homebrew for the first time, run the "Next steps" commands its installer prints (they add `brew` to your shell, especially on Apple silicon) before the commands below.
```bash
brew update
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
brew install opentofu
brew install azure-cli
brew install git
brew install --cask visual-studio-code
```

**Ubuntu and Debian:** copy the Terraform repository lines from HashiCorp's own page, https://developer.hashicorp.com/terraform/install (Linux, Ubuntu/Debian). First make sure the tools these steps use are installed (minimal images may not have them):
```bash
sudo apt update && sudo apt install -y curl wget gpg ca-certificates
```
Then:
```bash
sudo apt update && sudo apt install terraform

curl --proto '=https' --tlsv1.2 -fsSL https://get.opentofu.org/install-opentofu.sh -o install-opentofu.sh
chmod +x install-opentofu.sh   # read the script before you run it
./install-opentofu.sh --install-method deb

curl -fsSL 'https://azurecliprod.blob.core.windows.net/$root/deb_install.sh' | sudo bash
# or Microsoft's step-by-step method: https://learn.microsoft.com/cli/azure/install-azure-cli-linux

sudo apt install git
# VS Code: download the .deb from https://code.visualstudio.com, then:
sudo apt install ./<file>.deb
```
Other Linux distributions: see each tool's install page above.

**VS Code:** install the "HashiCorp Terraform" extension published by HashiCorp. To format `.tf` files on save, add this to your user settings (JSON):
```json
"[terraform]": {
  "editor.defaultFormatter": "hashicorp.terraform",
  "editor.formatOnSave": true
}
```

## Steps
Open a **new** terminal after installing, so it finds the new tools.

| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `terraform version` | `Terraform v1.x.x` and your platform, for example `on windows_amd64` |
| 2 | `tofu version` | `OpenTofu v1.x.x` and your platform |
| 3 | `az version` | A small JSON block with `"azure-cli"` and its version |
| 4 | `git --version` | `git version 2.x` |
| 5 | `git clone https://github.com/TechStoryExplained/techstory-labs.git` then `cd techstory-labs/terraform/course/00-3-setup/start` | You are in the lab folder |
| 6 | `terraform init` | "Terraform has been successfully initialized!" |
| 7 | `terraform apply`, read the plan, type `yes` | "Apply complete! Resources: 1 added", and an output like `name = "lab-calm-otter"` |

## Check your work
Run `terraform plan`. It says "No changes." If any version command says the command is not found or not recognised, close the terminal, open a new one and try again.

## Your turn
Open `exercise.md`.

## Cleanup
Run `terraform destroy`, read the plan, and type `yes`. Every lab in this course ends this way.

## Azure (only when you reach chapter 5, or now if you already have a personal subscription)
- Use a personal subscription or one given to you for learning. Never a work subscription that runs real systems.
- New to Azure? Create the free account when you reach chapter 5: its credit lasts 30 days.
- `az login`, then `az account show --output table` to check the active subscription, and `az account set --subscription "<name>"` to switch.
- Budget alert: Azure portal, Cost Management, Budgets, Add. A small monthly amount (for example 10), alerts at 50 % and 100 %, your email. A budget only sends email; it does not stop resources. New subscriptions can take up to 48 hours before budgets are available.
