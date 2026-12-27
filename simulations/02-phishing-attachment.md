# Phishing attachment

**MITRE ATT&CK:** T1566.001, Spearphishing Attachment · T1204.002, Malicious File · T1059.001, PowerShell · **Starting severity:** High

This imitates the moment after a user downloads and opens an attachment. No email is sent, so there is no mail evidence to investigate.

## Simulate

1. Copy [`simulated-attachment.cmd`](simulated-attachment.cmd) to the test user's Downloads folder.
2. Read the file. It starts PowerShell with an encoded command that writes `soc-lab-marker.txt` to the temp folder, and does nothing else.
3. Double-click it as the test user.

## Detect

```spl
index=sysmon EventCode=1 (Image="*\\powershell.exe" OR Image="*\\pwsh.exe") (ParentImage="*\\Downloads\\*" OR ParentCommandLine="*\\Downloads\\*" OR ParentImage="*\\WINWORD.EXE" OR ParentImage="*\\EXCEL.EXE" OR ParentImage="*\\OUTLOOK.EXE")
| table _time host User ParentImage ParentCommandLine Image CommandLine
```

Opening a `.cmd` file makes `cmd.exe` the parent process, so the Downloads path appears in `ParentCommandLine`.

## Investigate

```spl
index=sysmon host="<WINDOWS_HOST>" (EventCode=1 OR EventCode=3 OR EventCode=11)
| sort 0 _time
| table _time EventCode User ParentImage Image CommandLine TargetFilename DestinationIp
```

- Which file started the chain, and where did it come from?
- What does the encoded command do? See [how to decode it](03-encoded-powershell.md#decode-the-command).
- Did PowerShell create files, connect out or start other processes?
- In a real case: who sent the message, and who else received it?

## Respond

In a real case, isolate the host, keep the file and its hash, look for the same message in other mailboxes, and escalate.

## Clean up

```powershell
Remove-Item "$env:TEMP\soc-lab-marker.txt", "$env:USERPROFILE\Downloads\simulated-attachment.cmd"
```
