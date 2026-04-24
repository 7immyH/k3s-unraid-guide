# k3s on Unraid — VM Setup Guide

A complete guide for deploying a 2-node k3s Kubernetes cluster on Unraid using Ubuntu cloud-init images, with both Bash and PowerShell commands.

## What's Covered

- SSH key generation (PowerShell)
- Ubuntu 24.04 LTS cloud image setup
- Cloud-init configuration and ISO building (via Docker)
- VM creation and CPU pinning in Unraid
- k3s server + agent installation
- Remote kubectl access from Windows
- Smoke test deployment

## View the Guide

📖 **[Read the full guide](https://YOUR_USERNAME.github.io/k3s-unraid-guide/)**

## Hardware Specs

| Component | vCPUs | RAM | Disk |
|-----------|-------|-----|------|
| Unraid + Docker | Threads 0,6 | ~4 GB | — |
| k3s-server | Threads 1,7 | 3 GB | 20 GB |
| k3s-agent | Threads 2,8 | 3 GB | 20 GB |
| Free | Threads 3,9,4,10,5,11 | ~6 GB | — |

## Stack

- **Host:** Unraid 6.x on Ryzen 5 6c/12t, 16 GB RAM
- **VMs:** Ubuntu 24.04 LTS (cloud-init)
- **Kubernetes:** k3s (lightweight, CNCF-certified)
- **Workstation:** Windows + PowerShell

## License

MIT
