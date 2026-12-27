# SOC Home Lab

A small Security Operations Center lab built in VirtualBox. A Windows endpoint sends its logs to Splunk, a Kali machine generates attack activity, and I work the resulting alerts the way a Tier 1 SOC analyst would: validate, investigate, document, then close or escalate.

> **For education only.** Every simulation here is meant for virtual machines you own, on an isolated network.

## Architecture

```mermaid
flowchart LR
    subgraph lab["VirtualBox internal network"]
        K["Kali Linux<br/>attacker"] -->|"simulated attacks"| W["Windows 10<br/>endpoint"]
        W --> S["Event Logs + Sysmon"]
        S --> F["Splunk Universal Forwarder"]
        F -->|"TCP 9997"| E["Splunk Enterprise<br/>on Ubuntu Server"]
    end
    E -->|"alerts and searches"| A["SOC analyst"]
```

| Component | Role |
|---|---|
| VirtualBox | Runs and isolates the virtual machines |
| Windows 10 | Endpoint that is monitored and attacked |
| Sysmon | Detailed process, network, DNS, file and registry logging |
| Splunk Universal Forwarder | Ships Windows and Sysmon logs to the SIEM |
| Splunk Enterprise on Ubuntu Server | Indexes, searches and alerts on the logs |
| Kali Linux | Source of the simulated attacks |

## Attack scenarios

| Scenario | Main evidence | MITRE ATT&CK |
|---|---|---|
| [Brute force over RDP](simulations/01-brute-force.md) | Security 4625, Sysmon 3 | T1110.001 |
| [Phishing attachment](simulations/02-phishing-attachment.md) | Sysmon 1 and 11 | T1566.001, T1204.002, T1059.001 |
| [Encoded PowerShell](simulations/03-encoded-powershell.md) | Sysmon 1, Security 4688, PowerShell 4104 | T1059.001, T1027.010 |

The payloads are harmless: they only write a text file to the temp folder.

## Build it

1. [Requirements and virtual machines](docs/01-lab-setup.md)
2. [Splunk Enterprise on Ubuntu Server](docs/02-splunk-server.md)
3. [Windows logging, Sysmon and the forwarder](docs/03-windows-endpoint.md)
4. [Verify that logs arrive](docs/04-verify-logs.md)

## Work the alerts

- [Investigation workflow](docs/05-investigation-workflow.md)
- [Analyst cheat sheet](docs/06-cheat-sheet.md)
- [Incident report template](incident-reports/template.md)
- [Report outline: alert closed](incident-reports/scenario-forgotten-password.md)
- [Report outline: escalated to Tier 2](incident-reports/scenario-encoded-powershell.md)

## Repository layout

```text
configs/            Splunk, forwarder and Sysmon configuration
docs/               Build guides, workflow and cheat sheet
incident-reports/   Report template and two scenario outlines
simulations/        Attack scenarios, detections and harmless test scripts
```

## Placeholders

Lab addresses and account names are not published. Replace these with your own values and keep the real ones out of Git:

| Placeholder | Meaning |
|---|---|
| `<SPLUNK_SERVER_IP>` | Ubuntu Server address on the internal network |
| `<WINDOWS_IP>` | Windows endpoint address on the internal network |
| `<LAB_SUBNET>` | Internal network range in CIDR form |
| `<WINDOWS_HOST>` | Windows endpoint hostname as shown in Splunk |
| `<TEST_USER>` | Disposable Windows account used for testing |

## Skills practised

Virtualization and network segmentation, Windows and Linux administration, log collection, Splunk SPL, detection writing, alert triage, MITRE ATT&CK mapping and incident reporting.

## Acknowledgement

The lab's overall structure follows the *SOC Analyst L1 Home Lab* guide by Blueteamers. The documentation, configuration and test scripts in this repository were written separately.
