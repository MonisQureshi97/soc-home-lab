# 3. Windows logging, Sysmon and the forwarder

Run these commands in an elevated PowerShell window on the Windows VM.

## Turn on the extra Windows logs

Failed logons (4625) are normally audited already. Process creation (4688), its command line, and PowerShell script blocks (4104) need to be enabled:

```powershell
auditpol /set /subcategory:"Logon" /success:enable /failure:enable
auditpol /set /subcategory:"Process Creation" /success:enable

reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit" /v ProcessCreationIncludeCmdLine_Enabled /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging" /v EnableScriptBlockLogging /t REG_DWORD /d 1 /f
```

The `auditpol` names above are for English-language Windows.

## Install Sysmon

Sysmon does not log network connections with its default settings, so install it with the [lab configuration](../configs/sysmon/sysmon-config.xml):

```powershell
.\Sysmon64.exe -accepteula -i sysmon-config.xml
Get-Service Sysmon64
```

To apply later changes, use `.\Sysmon64.exe -c sysmon-config.xml`.

## Install the Universal Forwarder

1. Run the Splunk Universal Forwarder installer as administrator.
2. Copy both files from [`configs/universal-forwarder`](../configs/universal-forwarder) into `C:\Program Files\SplunkUniversalForwarder\etc\system\local\`. Merge them with any files already there.
3. Replace `<SPLUNK_SERVER_IP>` in `outputs.conf`.
4. Restart the service:

```powershell
Restart-Service SplunkForwarder
```

## If the Security or Sysmon log does not arrive

The forwarder may be running under a limited service account that cannot read those logs. `errorCode=5` in `C:\Program Files\SplunkUniversalForwarder\var\log\splunk\splunkd.log` means access was denied. Add the account to the Event Log Readers group and restart the service:

```powershell
net localgroup "Event Log Readers" "NT SERVICE\SplunkForwarder" /add
Restart-Service SplunkForwarder
```
