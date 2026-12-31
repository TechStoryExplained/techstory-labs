# Chapter 2 quiz: Terraform fundamentals

Answers are at the bottom.

**1.** What is a Terraform provider? *(objective 2b, lesson 2.1)*
- A. A cloud company that hosts Terraform
- B. The file where Terraform keeps state
- C. A plugin that knows a platform's resources and talks to its API
- D. A module from the public registry

**2.** A configuration says `version = "~> 4.1"` for a provider. Which versions does that allow? *(2a, lesson 2.1)*
- A. 4.1 or newer, but lower than 5.0
- B. Exactly 4.1.0
- C. Any version from 4.1 upwards, including 5.0
- D. 4.1.x only

**3.** What is `.terraform.lock.hcl` for, and what should you do with it? *(2a, lesson 2.1)*
- A. It stores secrets; never commit it
- B. It locks the state file during apply; delete it after each run
- C. It's a cache; add it to .gitignore
- D. It records the exact provider versions and checksums chosen; commit it so everyone gets the same versions

**4.** By default, how does Terraform decide which provider handles `resource "random_string" "suffix"`? *(2c, lesson 2.2)*
- A. From the order of the `required_providers` block
- B. From the first word of the resource type, matched to the provider's local name
- C. It asks every provider in turn
- D. From the file the resource is in

**5.** Why would you add `alias = "shared"` to a second `provider "azurerm"` block? *(2c, lesson 2.2)*
- A. To use a different version of the provider
- B. To rename the provider in the registry
- C. To make the provider optional
- D. To give the same provider a second configuration, for example another subscription, chosen per resource with `provider = azurerm.shared`

**6.** What does Terraform state record? *(2d, lesson 2.3)*
- A. Which real object each resource address is, and the attributes Terraform recorded for it
- B. Only the names of the files in the folder
- C. The full history of every plan you ran
- D. Your Azure password

**7.** A resource output is marked `sensitive = true`. What is true? *(2d, lesson 2.3)*
- A. The value is encrypted in the state file
- B. Terraform hides it in normal CLI output, but it's still stored in state in plain text
- C. The value never reaches the state file
- D. The provider refuses to create the resource

**8.** The state file is lost while the resources still exist in Azure. What does the next `terraform plan` most likely show? *(2d, lesson 2.3)*
- A. No changes
- B. It plans to destroy everything
- C. It plans to create everything again, because it no longer knows the resources are its own
- D. It rebuilds the state file from Azure by itself

---
**Answers:** 1 C, 2 A, 3 D, 4 B, 5 D, 6 A, 7 B, 8 C
