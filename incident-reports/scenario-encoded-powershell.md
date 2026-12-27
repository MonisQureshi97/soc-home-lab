# Report outline: encoded PowerShell, escalated to Tier 2

> Practice scenario, not a record of a real incident. Copy the [template](template.md) and fill it in with events from your own lab.

**Situation:** A file opened from Downloads starts PowerShell with an encoded command. The user cannot explain it.

**Recreate it:** Run the [phishing attachment simulation](../simulations/02-phishing-attachment.md).

## Evidence to hand over

| Item | Evidence |
|---|---|
| Process chain | Sysmon 1: parent, child, command lines and hashes |
| Decoded command | 4104 script block, or the Base64 text decoded without running it |
| Files created | Sysmon 11 |
| Network activity | Sysmon 3 and 22, or a note that none was found |
| Persistence | Sysmon 13 for Run keys, or a note that none was found |
| Scope | Same command or file hash on other hosts |

## Decision

**Escalate** because the execution came from a downloaded file, the command was obscured, and no legitimate owner was found. State what is confirmed separately from what is suspected. For example, the harmless lab script makes no network connection, so the report should not claim command-and-control activity.
