# Chapter 1 quiz: Infrastructure as code

Answers are at the bottom.

**1.** A team has built its test environment by clicking through the Azure portal. What does infrastructure as code give them that the portal doesn't? *(objective 1a, lesson 1.1)*
- A. A written, reviewable record of the environment that can build it again
- B. A faster portal
- C. Automatic backups of the data in their databases
- D. No need for an Azure subscription

**2.** You rebuild an environment from Terraform code after the old one was deleted. What happens to the rows that were in the old database? *(1b, lesson 1.1)*
- A. Terraform restores them from state
- B. Terraform restores them from the provider's cache
- C. They're gone: Terraform builds infrastructure, and data needs its own backups
- D. They come back on the next `terraform apply`

**3.** Which sentence describes a declarative tool? *(1a, lesson 1.2)*
- A. You write each step in order, and the tool runs them
- B. You record clicks in the portal and replay them
- C. You can only use it for one cloud
- D. You describe the end result, and the tool works out the steps

**4.** A configuration has `count = 3` on a storage account. You change it to `count = 2` and run `terraform plan`. What does the plan propose? *(1b, lesson 1.2)*
- A. Create two new storage accounts
- B. Destroy one storage account, the one with index 2
- C. Destroy all three and create two
- D. Nothing: count only matters on the first apply

**5.** You run a script that creates a resource group, and then run it a second time. You run `terraform apply` with the same configuration twice. Which is the most likely difference? *(1b, lesson 1.2)*
- A. The script may fail or create a duplicate; the second apply reports no changes
- B. Both create a second resource group
- C. The second apply deletes the resource group
- D. There's no difference

**6.** What does Terraform's multi-cloud support mean in practice? *(1c, lessons 1.2 and 0.2)*
- A. One configuration runs unchanged on every cloud
- B. Terraform moves resources between clouds for you
- C. The same language and workflow, with a different provider and resource types for each platform
- D. You need a separate Terraform installation per cloud

---
**Answers:** 1 A, 2 C, 3 D, 4 B, 5 A, 6 C
