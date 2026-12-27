# 5. Investigation workflow

```mermaid
flowchart TD
    A["Alert"] --> B["Validate: did the events really happen?"]
    B --> C["Scope: source, user, host, time window"]
    C --> D["Correlate: Security, Sysmon and PowerShell logs"]
    D --> E["Assess severity and impact"]
    E --> F["Record evidence"]
    F --> G{"Explained and benign?"}
    G -->|"Yes, verified"| H["Close with reason"]
    G -->|"No or unsure"| I["Escalate to Tier 2"]
```

## Questions to answer

1. **Rule:** What condition fired, and do the raw events match it?
2. **Source:** Is the source address internal, expected, or known to be malicious?
3. **User:** Is this normal for the account? Can the user confirm it through a trusted channel?
4. **Host:** What else happened on this machine around the same time?
5. **Process:** What was the parent process and full command line? Did it start child processes?
6. **Outcome:** Did the activity succeed? For failed logons, look for a later 4624.

Private lab addresses have no public reputation, so services such as AbuseIPDB or VirusTotal only help with public addresses, domains and file hashes.

## Severity

| Severity | Meaning | Usual action |
|---|---|---|
| Low | Little impact, likely normal activity | Monitor or close |
| Medium | Possible impact, needs explanation | Investigate |
| High | Likely malicious or significant impact | Escalate |
| Critical | Active threat with severe impact | Escalate immediately |

## Evidence to keep

- The search used, its time range, and exported results
- Original event details, including record IDs
- Process tree and command lines
- Timeline with a stated time zone
- User verification, if there was any
- Hashes, addresses, domains and URLs

Redact addresses, usernames and hostnames before publishing any of it.
