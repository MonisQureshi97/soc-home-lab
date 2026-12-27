# 1. Requirements and virtual machines

## Host requirements

| Resource | Minimum | Comfortable |
|---|---|---|
| CPU | 2 cores | 4 cores or more |
| RAM | 8 GB | 16 GB or more |
| Free disk | 100 GB | 200 GB on an SSD |
| Virtualization | VT-x or AMD-V enabled in BIOS/UEFI | Same |

With 8 GB of RAM, avoid running all three virtual machines at once.

## Downloads

Use the official sources and current supported releases:

- [VirtualBox](https://www.virtualbox.org/)
- [Windows 10](https://www.microsoft.com/software-download/windows10)
- [Kali Linux](https://www.kali.org/get-kali/)
- [Ubuntu Server](https://ubuntu.com/download/server)
- [Splunk Enterprise](https://www.splunk.com/en_us/download/splunk-enterprise.html)
- [Splunk Universal Forwarder](https://www.splunk.com/en_us/download/universal-forwarder.html)
- [Sysmon](https://learn.microsoft.com/sysinternals/downloads/sysmon)

## Virtual machines

Starting points, to adjust for your host:

| VM | RAM | Disk |
|---|---|---|
| Windows 10 | 4 GB | 50 GB, dynamically allocated |
| Ubuntu Server with Splunk | 4 GB or more | 50 GB or more, dynamically allocated |
| Kali Linux | 2 GB or more | 25 GB or more, dynamically allocated |

## Network

Each VM has two adapters:

| Adapter | Mode | Purpose |
|---|---|---|
| 1 | Internal Network, same name on every VM | Attacks and log forwarding between VMs |
| 2 | NAT | Internet access for installs and updates |

An internal network is created by typing its name in the VM's network settings. It is different from a host-only network: the host computer cannot reach VMs through it.

VirtualBox does not assign addresses on an internal network unless you configure a DHCP server for it, so give each VM a static address in a private range of your choice.

To open Splunk Web from the host, add a port-forwarding rule to the Ubuntu VM's NAT adapter:

| Protocol | Host IP | Host port | Guest port |
|---|---|---|---|
| TCP | localhost address | 8000 | 8000 |

## Before running simulations

- Confirm that the VMs can reach each other on the internal network.
- Turn on time synchronization on every VM. Mismatched clocks break event timelines.
- Disconnect the NAT adapter on Windows and Kali.
- Take a snapshot of each VM so you can roll back.
