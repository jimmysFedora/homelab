# printserver

Configures `rpi-printer` (Pi Zero 2 W) as the household print **and** scan server:
CUPS (shared USB printer, gutenprint drivers) + SANE network backend (`saned`, port 6566).

Everything here was originally done by hand on the host — this role exists so the
box can be rebuilt from Git instead of from shell history.

## Run

```sh
cd ansible
ansible-playbook playbooks/printserver.yml --check --diff   # dry run first
ansible-playbook playbooks/printserver.yml
```

Then verify from a client:

```sh
scanimage -L                                    # sees saned@192.168.23.75
lpstat -h 192.168.23.75 -p                      # sees shared queues
```

## Variables (`inventory/group_vars/printserver.yml`)

| Var | Purpose |
|---|---|
| `printserver_packages` | apt packages (cups, gutenprint, sane-utils, avahi) |
| `printserver_allow_networks` | saned allow-list |
| `printserver_admin_users` | added to `lpadmin` + `scanner` |
| `printserver_authorized_keys` | user -> SSH public key |

## Careful

- `files/cupsd.conf` and `files/default-saned` are verbatim copies of the live
  files on the Pi. Edit them here, then run with `--check --diff` first; the
  cupsd task writes a `.bak` and `cupsd -t` validates before replacing.
- Printer *queues* (`/etc/cups/printers.conf`) are not managed here — that file
  holds device URIs and PPD state and is safer to back up than to template.
- The saned allow-list is the only thing standing between the LAN and your
  scanner; keep `printserver_allow_networks` as narrow as it actually needs to be.
