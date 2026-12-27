# 6. Analyst cheat sheet

## Windows events

| ID | Log | Meaning |
|---|---|---|
| 4624 | Security | Successful logon |
| 4625 | Security | Failed logon |
| 4634 | Security | Logoff |
| 4688 | Security | Process created |
| 4689 | Security | Process ended |
| 4720 | Security | User account created |
| 4726 | Security | User account deleted |
| 4732 | Security | Member added to a local security group |
| 4740 | Security | Account locked out |
| 1102 | Security | Audit log cleared |
| 7045 | System | Service installed |
| 4104 | PowerShell Operational | Script block logged |

Common logon types: 2 interactive, 3 network, 7 unlock, 10 remote interactive. RDP with Network Level Authentication often records failures as type 3.

## Sysmon events

| ID | Meaning |
|---|---|
| 1 | Process created |
| 3 | Network connection |
| 7 | Image loaded |
| 11 | File created |
| 13 | Registry value set |
| 22 | DNS query |
| 23 | File deleted, copy archived |
| 25 | Process tampering |

The lab configuration collects 1, 3, 11, 13 and 22. The others need extra rules.

## Splunk searches

```spl
# Failed logons by source
index=windows EventCode=4625 | stats count BY Source_Network_Address | sort - count

# Process creation from Sysmon
index=sysmon EventCode=1 | table _time host User ParentImage Image CommandLine

# Outbound connections by process
index=sysmon EventCode=3 | stats count BY Image, DestinationIp, DestinationPort

# DNS queries
index=sysmon EventCode=22 | stats count BY Image, QueryName

# PowerShell script blocks
index=windows EventCode=4104 | table _time host Message

# Everything on one host, in order
(index=windows OR index=sysmon) host="<WINDOWS_HOST>" | sort 0 _time | table _time source EventCode
```

Lines beginning with `#` are labels, not part of the search.

## MITRE ATT&CK

| ID | Technique |
|---|---|
| T1078 | Valid Accounts |
| T1110 | Brute Force |
| T1059.001 | PowerShell |
| T1027 | Obfuscated Files or Information |
| T1105 | Ingress Tool Transfer |
| T1055 | Process Injection |
| T1547.001 | Registry Run Keys / Startup Folder |
| T1566.001 | Spearphishing Attachment |

## Terms

- **IOC:** evidence that a compromise may have happened, such as a hash, domain or address.
- **IOA:** behaviour that suggests an attack in progress, such as many failed logons or an odd parent process.
- **True positive:** the alert found real malicious activity.
- **False positive:** the alert fired on benign activity.
