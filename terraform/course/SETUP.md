# Set up your computer for the course

This is the written version of lesson 0.3. Follow the part for your system, then the parts that are the same for everyone.
You need about 20 minutes. Nothing here costs money.

What you install:

| Tool | What it's for |
| --- | --- |
| Terraform | The main tool of the course (chapters 1 to 9) |
| OpenTofu | The open-source fork of Terraform, used from chapter 10. Installs next to Terraform |
| Azure CLI (`az`) | Signs you in to Azure from a terminal. Terraform uses that sign-in from chapter 5 |
| Git | Downloads the lab files |
| VS Code | The editor, with HashiCorp's Terraform extension |

The labs need Terraform 1.11 or later and OpenTofu 1.11 or later. Newer is fine.

**Official pages for everything this guide installs** (download links, and the steps for any system not covered here):

| What | Where |
| --- | --- |
| Terraform | https://developer.hashicorp.com/terraform/install |
| OpenTofu | https://opentofu.org/docs/intro/install/ |
| Azure CLI | https://learn.microsoft.com/cli/azure/install-azure-cli |
| Git | https://git-scm.com/downloads |
| VS Code | https://code.visualstudio.com/download |
| HashiCorp Terraform extension for VS Code | https://marketplace.visualstudio.com/items?itemName=HashiCorp.terraform |
| winget (Windows package manager) | https://learn.microsoft.com/windows/package-manager/winget/ |
| Homebrew (macOS) | https://brew.sh |
| Azure free account (from chapter 5) | https://azure.microsoft.com/free |
| Azure budgets | https://learn.microsoft.com/azure/cost-management-billing/costs/tutorial-acm-create-budgets |
| The labs repository | https://github.com/TechStoryExplained/techstory-labs |

**When you need each tool:**

| Tool | Needed from |
| --- | --- |
| Terraform, Git, an editor | Now (chapter 0) |
| OpenTofu | Each lab is tested with it, and the course switches to it in chapter 10 |
| Azure CLI | Chapter 5, the first Azure lab |
| VS Code and the HashiCorp extension | Optional. Any editor works; VS Code is what you see in the videos |

Installing everything now in one go is easiest, but nothing breaks if you add OpenTofu and the Azure CLI later.

Jump to: [Windows](#windows) · [macOS](#macos) · [Linux](#linux-ubuntu-and-debian) · then [Check](#check-that-everything-works), [VS Code](#vs-code), [Lab files](#get-the-lab-files), [Azure](#azure-from-chapter-5)

---

## Windows
Windows 10 and 11 come with `winget`, the Windows package manager.

1. Open **Windows Terminal** or **PowerShell**. You don't need to run it as administrator.
2. Run these one at a time. If Windows asks for permission to make changes, choose **Yes**. The first time, winget may ask you to accept its terms: type `Y`.
   ```powershell
   winget install --exact --id Hashicorp.Terraform
   winget install --exact --id OpenTofu.Tofu
   winget install --exact --id Microsoft.AzureCLI
   winget install --exact --id Git.Git
   winget install --exact --id Microsoft.VisualStudioCode
   ```
   `--exact` makes winget install that package ID and nothing with a similar name.
3. **Close the terminal and open a new one.** Only terminals opened after the install can find the new tools.

If `winget` is not found, install "App Installer" from the Microsoft Store. Hashicorp.Terraform and Git.Git are community-maintained winget packages. You can also download Terraform from https://developer.hashicorp.com/terraform/install and Git from https://git-scm.com.

## macOS
You'll use Homebrew.

1. If you don't have Homebrew, install it with the command on https://brew.sh. When it finishes, it prints **Next steps**: run those commands first (they add `brew` to your terminal, especially on Macs with Apple chips). Otherwise `brew` won't be found.
2. Install the tools:
   ```bash
   brew update
   brew tap hashicorp/tap
   brew install hashicorp/tap/terraform
   brew install opentofu
   brew install azure-cli
   brew install git
   brew install --cask visual-studio-code
   ```
   Terraform comes from HashiCorp's own tap, which is why it takes two commands. `--cask` is Homebrew's way of installing a desktop app.
3. Open a new terminal window.

## Linux (Ubuntu and Debian)
1. Make sure the download and signing tools are there (minimal installs may not have them):
   ```bash
   sudo apt update && sudo apt install -y curl wget gpg ca-certificates
   ```
2. **Terraform:** add HashiCorp's package repository once. The first line downloads HashiCorp's signing key, so apt can check that packages really come from HashiCorp. The second adds the repository. These match HashiCorp's install page (https://developer.hashicorp.com/terraform/install, Linux, Package manager, Ubuntu/Debian) as of December 2026; if they ever stop working, copy them from there.
   ```bash
   wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
   echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
   sudo apt update && sudo apt install terraform
   ```
   From now on Terraform updates with the rest of your system.
3. **OpenTofu:** download the official install script, read it, then run it with the deb method:
   ```bash
   curl --proto '=https' --tlsv1.2 -fsSL https://get.opentofu.org/install-opentofu.sh -o install-opentofu.sh
   chmod +x install-opentofu.sh
   ./install-opentofu.sh --install-method deb
   ```
4. **Azure CLI:** Microsoft's one-line script:
   ```bash
   curl -fsSL 'https://azurecliprod.blob.core.windows.net/$root/deb_install.sh' | sudo bash
   ```
   If you'd rather not pipe a script into sudo, use Microsoft's step-by-step method: https://learn.microsoft.com/cli/azure/install-azure-cli-linux
5. **Git:**
   ```bash
   sudo apt install git
   ```
6. **VS Code:** download the `.deb` from https://code.visualstudio.com, then, in the folder you downloaded it to:
   ```bash
   sudo apt install ./<file>.deb
   ```
   When it asks whether to add Microsoft's repository, say yes, so VS Code updates with your system.

Other distributions: Terraform's page has RHEL, Fedora and others; OpenTofu: https://opentofu.org/docs/intro/install/ ; Azure CLI: https://learn.microsoft.com/cli/azure/install-azure-cli

---

## Check that everything works
Open a **new** terminal and run:

| Command | What you should see |
| --- | --- |
| `terraform version` | `Terraform v1.x.x` and your platform, for example `on windows_amd64` |
| `tofu version` | `OpenTofu v1.x.x` and your platform |
| `az version` | A small JSON block with `"azure-cli"` and its version |
| `git --version` | `git version 2.x` |

## VS Code
1. Open the Extensions panel, search for **HashiCorp Terraform**, and install the one published by HashiCorp. It colours the code and completes resource names.
2. To format `.tf` files every time you save (the same as `terraform fmt`), open your user settings (JSON) and add:
   ```json
   "[terraform]": {
     "editor.defaultFormatter": "hashicorp.terraform",
     "editor.formatOnSave": true
   }
   ```

## Get the lab files
In a terminal, go to the folder where you keep your projects, then:
```bash
git clone https://github.com/TechStoryExplained/techstory-labs.git
```
Open the `techstory-labs` folder in VS Code. Each lesson with a lab has its own folder under `terraform/course/`. To test your setup now, do the lab in [00-3-setup](00-3-setup).

---

## Azure (from chapter 5)
Chapters 1 to 4 don't need Azure. Do this part now only if you already have a personal subscription. If you're new to Azure, wait until chapter 5 to create the free account: its credit has to be used within 30 days of signing up. The Azure part of the course takes longer than 30 days for most people, so plan on paying for the later labs yourself. Each lab states roughly what it costs, and most cost a few cents to a couple of dollars if you clean up straight after.

**Which subscription:** a personal one, or one given to you for learning. Never a work subscription that runs real systems: the labs create and delete resources.

**Sign in:**
```bash
az login
az account show --output table
```
`az login` opens a sign-in window (on macOS and Linux, your browser). If you have more than one subscription, it asks which one to use. `az account show` shows the active one; Terraform uses that one too, unless you tell it otherwise later. To switch, use the subscription ID rather than the name, so there's no doubt which one you mean:
```bash
az account set --subscription "<subscription-id>"
```

**Before the first Azure lab, check for `ARM_` variables.** Terraform's Azure provider also reads settings from environment variables that start with `ARM_` (for example `ARM_SUBSCRIPTION_ID`), and those win over the Azure CLI. If you've used Terraform on this machine before, list their names (not their values, so nothing secret ends up on screen):
```bash
env | grep '^ARM_' | cut -d= -f1          # Bash / zsh
```
```powershell
Get-ChildItem Env:ARM_* | Select-Object Name   # PowerShell
```
No output means none are set. If you find one you didn't expect, remove it for this terminal (`unset ARM_SUBSCRIPTION_ID`, or `Remove-Item Env:ARM_SUBSCRIPTION_ID`).

**Budget alert:** Azure portal > Cost Management > Budgets > Add. Pick a small monthly amount (for example 10), add alerts at 50 % and 100 %, sent to your email. On a brand-new subscription, Budgets can take up to 48 hours to become available; try again the next day. Creating a budget needs Owner or Contributor on the subscription, which you have on your own subscription.
A budget alert only sends an email, and it isn't instant: Azure's cost data usually lags 8 to 24 hours, and budgets are checked once a day. It doesn't stop or delete anything. What keeps your costs down is the cleanup step at the end of every lab.

---

## If something doesn't work
| Problem | Fix |
| --- | --- |
| "command not found" or "is not recognized" | Close the terminal and open a new one. It was open before the install |
| `winget` not found | Install "App Installer" from the Microsoft Store |
| `brew` not found after installing Homebrew | Run the "Next steps" commands the Homebrew installer printed |
| `az login` opens nothing | Use `az login --use-device-code` and follow the link it prints |
| Version older than 1.11 | Update: `winget upgrade --id <package id>`, `brew upgrade <name>`, or `sudo apt upgrade` |
| Budgets missing in the portal | New subscription: wait up to 48 hours |

Still stuck? Compare with the video, lesson 0.3.
