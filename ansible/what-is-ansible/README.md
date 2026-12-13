# What is Ansible: companion files

The exact files from the video. They install and start nginx on two Ubuntu servers and show what Ansible prints on a
first run, a repeat run, and a run after nginx was stopped on one server.

Tested on Azure with three Ubuntu 24.04 VMs (one control node, two web servers) and ansible-core 2.21.7 from pipx, and in a container with 2.22.1. The output is the same as in the video.

## What you need
- Three Ubuntu 24.04 VMs you are allowed to create and delete (a disposable lab). One is the control node; it can also
  be your own Linux or macOS machine, or Windows through WSL.
- The two web servers reachable from the control node over SSH on their private addresses. Allow SSH only from the
  control node (and from your own IP to the control node). You do not need to open port 80 to the internet: check
  nginx from the control node with `curl http://<web1-private-ip>`.
- An admin user with SSH key login and sudo on the web servers. On Azure Ubuntu images the admin user you create
  usually gets passwordless sudo through cloud-init; if yours asks for a password, add `--ask-become-pass` to the playbook command.
- The web servers need package repository access (outbound internet or a mirror) for apt.

## Steps
1. On the control node, install Ansible: `sudo apt install pipx`, then `pipx install ansible-core`. On Ubuntu 24.04
   (Python 3.12) this gives ansible-core 2.21.x; 2.22 needs Python 3.13 or newer on the control node. Both print the same
   output for this example. Check: `ansible --version`.
2. Give new VMs a few minutes to finish first boot. On each one, `cloud-init status --wait` returns when it is done;
   until then an automatic apt run can hold the package lock and the first playbook run can fail on it.
3. Put your private key on the control node (never commit it) and make sure `ssh azureuser@<web1-private-ip>` works.
4. Trust the servers' host keys once. Connect with `ssh` to each server and compare the fingerprint with the one the
   VM shows (for example from the VM's serial console or boot log) before typing yes. Do not turn off host key checking.
5. Edit `inventory.ini`: replace `10.0.0.5` and `10.0.0.6` with your servers' real private addresses, and
   `azureuser` with your admin user.
6. `ansible-inventory -i inventory.ini --graph`, then `ansible web -m ping -i inventory.ini` (both should answer pong).
7. `ansible-playbook -i inventory.ini site.yml --syntax-check`
8. First run: `ansible-playbook -i inventory.ini site.yml`
9. Run it again straight away: every task `ok`, `changed=0`.
10. On web2 only: `sudo systemctl stop nginx`. Run the playbook again: only web2's service task is `changed`.
11. Check both: `ansible web -i inventory.ini -m ansible.builtin.command -a "systemctl is-active nginx"` and
    `... -a "systemctl is-enabled nginx"`.
12. Delete the lab resources when you are done. Deallocating a VM stops compute charges but disks and public IPs
    can still cost money.

## Files
- `inventory.ini`: one group, `web`, with two hosts and the login user.
- `site.yml`: one play, two tasks (apt, service).
- `ansible.cfg`: `interpreter_python = auto_silent` hides ansible-core's per-host warning about the discovered Python,
  so your output matches the video. Remove it to see the warning.

## Notes
- `update_cache: true` runs the equivalent of `apt-get update` on every run. It still reports `ok` when nginx is already
  installed. In your own playbooks, `cache_valid_time: 3600` limits the refresh to once an hour.
- Host order in the output can differ from run to run.
- Do not commit keys, real IP addresses or anything that identifies your subscription.
