# Tech Story Labs

Small, hands-on labs that go with Tech Story videos (youtube.com/@TechStoryExplained).
Each lab lives in its own folder and reproduces exactly what the video shows.

| Lab | Video | Folder |
| --- | --- | --- |
| What Is Terraform? One resource group, a tag change, drift, and cleanup on Azure | What Is Terraform? (link added at publish) | [terraform/what-is-terraform](terraform/what-is-terraform) |

## Before you run any lab
- Use a disposable or explicitly approved non-production environment. Labs create real cloud resources, and real resources can cost money.
- Read every plan before you approve it, and clean up when you are done. Each lab's README ends with a cleanup step.
- Never commit state files, saved plans or secrets. The `.gitignore` in this repository covers the usual Terraform file names.
- Do not bypass policies or weaken safeguards to make a lab work.

## License
To be decided by the owner before publishing (proposal: MIT).
