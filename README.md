# Tech Story Labs

Small, hands-on labs that go with Tech Story videos (youtube.com/@TechStoryExplained).
Each lab lives in its own folder and reproduces exactly what the video shows.

| Lab | Video | Folder |
| --- | --- | --- |
| What Is Terraform? One resource group, a tag change, drift, and cleanup on Azure | [Terraform in 5 Minutes: Infrastructure as Code Explained](https://youtu.be/xk_Wv2XbHqo) | [terraform/what-is-terraform](terraform/what-is-terraform) |
| What Is Ansible? Install and start nginx on two Ubuntu servers, run it again, fix a stopped service | [Ansible for Beginners: How It Works in 6 Minutes](https://youtu.be/K-HathaSw3Q) | [ansible/what-is-ansible](ansible/what-is-ansible) |

## Courses
| Course | Folder |
| --- | --- |
| Terraform Zero to Production on Azure (with OpenTofu), in production | [terraform/course](terraform/course) |

## Before you run any lab
- Use a disposable or explicitly approved non-production environment. Labs create real cloud resources, and real resources can cost money.
- Read every plan before you approve it, and clean up when you are done. Each lab's README ends with a cleanup step.
- Never commit state files, saved plans, private keys or secrets. The `.gitignore` in this repository covers the usual Terraform file names.
- Do not bypass policies or weaken safeguards to make a lab work.
