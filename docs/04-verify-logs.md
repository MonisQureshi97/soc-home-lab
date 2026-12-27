# 4. Verify that logs arrive

Check the pipeline before running any simulation. Missing logs look the same as a quiet network.

In **Search & Reporting**, set the time range to the last 15 minutes and run:

| Check | Search |
|---|---|
| Windows events | `index=windows` |
| Sysmon events | `index=sysmon` |
| Events per host and source | `(index=windows OR index=sysmon) \| stats count latest(_time) AS last_seen BY host, source \| convert ctime(last_seen)` |
| Sysmon fields are extracted | `index=sysmon EventCode=1 \| table _time host Image CommandLine ParentImage` |

Then lock the Windows VM, enter one wrong password, sign in, and look for the failure:

```spl
index=windows source="WinEventLog:Security" EventCode=4625
```

## Troubleshooting

| Symptom | Check |
|---|---|
| Nothing arrives | `SplunkForwarder` service is running, and the address in `outputs.conf` is correct |
| Connection refused | Splunk is listening on 9997 and the firewall allows it: `Test-NetConnection <SPLUNK_SERVER_IP> -Port 9997` |
| Only Application and System logs arrive | [Forwarder permissions](03-windows-endpoint.md#if-the-security-or-sysmon-log-does-not-arrive) |
| Events arrive but the index is empty | Both indexes exist on the Splunk server |
| Sysmon events have no `Image` field | The Splunk Add-on for Sysmon is installed |
| Events show at the wrong time | Clock and time zone on every VM |
