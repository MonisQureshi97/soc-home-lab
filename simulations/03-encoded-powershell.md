# Encoded PowerShell

**MITRE ATT&CK:** T1059.001, PowerShell · T1027.010, Command Obfuscation · **Starting severity:** High

Encoding hides what a command does from a quick look at the process list. Administrators and software use it too, so the alert is a reason to decode the command, not proof of an attack.

## Simulate

In a PowerShell window on the Windows VM:

```powershell
$command = "Set-Content -Path (Join-Path `$env:TEMP 'soc-lab-marker.txt') -Value 'SOC lab simulation'"
$encoded = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($command))
powershell.exe -NoProfile -EncodedCommand $encoded
```

This writes a text file to the temp folder and does nothing else.

## Detect

```spl
index=sysmon EventCode=1 (Image="*\\powershell.exe" OR Image="*\\pwsh.exe")
| regex CommandLine="(?i)\s[-/]e(c|n[a-z]*)?\s+\S{20,}"
| table _time host User ParentImage Image CommandLine
```

The expression matches `-e`, `-ec`, `-enc` and longer forms, but not `-ExecutionPolicy`.

Security event 4688 should show the same process, and 4104 should show the decoded script:

```spl
index=windows EventCode=4688 New_Process_Name="*\\powershell.exe" | table _time host New_Process_Name Process_Command_Line
index=windows EventCode=4104 Message="*soc-lab-marker*" | table _time host Message
```

Run these as two separate searches.

## Decode the command

Decode the Base64 text without running it:

```powershell
[Text.Encoding]::Unicode.GetString([Convert]::FromBase64String("<BASE64_TEXT>"))
```

## Investigate

- Is the parent process expected? An Office application or a script in Downloads is suspicious.
- Does the decoded command download, execute or hide anything?
- Look for Sysmon 3 (connections), 11 (files) and 13 (Run keys) around the same time.

## Respond

Close it if the decoded command and its owner are verified. Otherwise keep the command line and script block, isolate the host if needed, and escalate.
