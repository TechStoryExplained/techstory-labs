# Terraform Zero to Production on Azure: course labs

Labs for the Tech Story course "Terraform Zero to Production on Azure (with OpenTofu)" (youtube.com/@TechStoryExplained).
The course follows the HashiCorp Terraform Associate (004) objectives and goes further: secrets kept out of state, state on Azure Storage, OpenTofu, a GitHub Actions pipeline without stored passwords, the free team platforms, and a capstone.

Each hands-on lesson has one folder here. The video shows the idea; the lab is where you practise it.

## How a lab works
Every lab folder has the same parts:

| Part | What it is |
| --- | --- |
| `README.md` | Goal, what you need, cost, time, steps, how to check your work, cleanup |
| `start/` | The code you begin with |
| `solution/` | The finished code. Try the lab first, then compare |
| `exercise.md` | A "your turn" task that changes one thing from the video, so you apply it instead of copying it |
| `lab.json` | Lesson number, title, whether it needs Azure, and the minimum tool versions (used by the automated tests) |

Chapters 1 to 4 run on your own machine with no cloud account. From chapter 5 you need a personal Azure subscription. Every lab that creates Azure resources states what it costs and ends with a cleanup step.

## Chapters
| # | Chapter | Labs |
| --- | --- | --- |
| 0 | Start here | Coming soon |
| 1 | Infrastructure as code | Coming soon |
| 2 | Terraform fundamentals | Coming soon |
| 3 | Core workflow | Coming soon |
| 4 | Writing configuration | Coming soon |
| 5 | Secrets and sensitive data | Coming soon |
| 6 | Modules | Coming soon |
| 7 | State on Azure Storage | Coming soon |
| 8 | Day-two operations | Coming soon |
| 9 | HCP Terraform | Coming soon |
| 10 | OpenTofu | Coming soon |
| 11 | The GitHub pipeline | Coming soon |
| 12 | Running Terraform as a team: the free platforms | Coming soon |
| 13 | Capstone | Coming soon |

## Terraform or OpenTofu?
Every lab is tested with both. Where a command differs, the lab says so. Replace `terraform` with `tofu` if you use OpenTofu.

## Safety rules for every lab
- Use a personal or explicitly approved non-production subscription. Never run a lab against production.
- Read every plan before you approve it.
- Never commit state files, saved plans, `.tfvars` files or secrets. The repository `.gitignore` covers the usual file names.
- Clean up when you are done. Resources left running cost money.

## For contributors
- Copy `_template/` to a new folder named `<chapter>-<lesson>-<short-name>`, for example `03-2-reading-a-plan`.
- `_tools/check_labs.py` checks that every lab has its parts. `_tools/run_labs.py` validates every lab with Terraform and OpenTofu, and runs the full apply, plan and destroy cycle for labs that do not need Azure.
- The workflow `.github/workflows/course-labs.yml` runs both on every pull request that touches this folder.
