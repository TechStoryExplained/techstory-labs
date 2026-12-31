# Chapter 3 quiz: The core workflow

Answers are at the bottom.

**1.** You clone a repository with a Terraform configuration and want to run a plan. Which command has to come first? *(objective 3b, lesson 3.1)*
- A. `terraform fmt`
- B. `terraform validate`
- C. `terraform apply`
- D. `terraform init`

**2.** What does `terraform validate` check? *(3c, lesson 3.1)*
- A. Whether the configuration is valid on its own: syntax, argument names and types, without contacting any API
- B. Whether the resources already exist in Azure
- C. Whether your Azure costs stay under budget
- D. Whether the state file is up to date

**3.** In a pipeline you want the build to fail when files aren't formatted, without changing them. Which command? *(3g, lesson 3.1)*
- A. `terraform fmt`
- B. `terraform validate -fmt`
- C. `terraform fmt -check`
- D. `terraform plan -fmt`

**4.** A plan shows `-/+` in front of a resource. What does that mean? *(3d, lesson 3.2)*
- A. The resource is updated in place
- B. The resource is destroyed first and then created again
- C. The resource is created first and then the old one destroyed
- D. The resource is ignored

**5.** You saved a plan with `terraform plan -out=tfplan`. Before you apply it, a teammate applies a different change to the same state. What happens when you run `terraform apply tfplan`? *(3e, lesson 3.2)*
- A. It applies your plan anyway
- B. It merges both changes
- C. Terraform refuses, because the saved plan is stale
- D. It asks you to type yes twice

**6.** What does `terraform destroy` delete? *(3f, lesson 3.3)*
- A. The resources tracked in the current state
- B. Everything in the Azure subscription
- C. Everything in the resource group you're signed in to
- D. Only resources created in the last apply

**7.** What does `-auto-approve` do, and where does it belong? *(3e, lesson 3.3)*
- A. It approves the provider license; use it once
- B. It skips the yes prompt; meant for pipelines where someone approves the plan in an earlier step
- C. It makes apply faster on your laptop
- D. It rolls back automatically if apply fails

**8.** An apply fails halfway: two resources were created, the third failed. What should you do? *(3e, lesson 3.3)*
- A. Nothing, Terraform rolled everything back
- B. Delete the state file and start again
- C. Run `terraform apply -auto-approve` until it works
- D. Fix the problem, run a fresh plan to see what's left, read it, then apply again

---
**Answers:** 1 D, 2 A, 3 C, 4 B, 5 C, 6 A, 7 B, 8 D
