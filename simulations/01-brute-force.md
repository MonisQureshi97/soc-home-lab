# Brute force over RDP

**MITRE ATT&CK:** T1110.001, Password Guessing · **Starting severity:** Medium

Kali tries a short list of wrong passwords against a test account on the Windows VM. Each failure should create Security event 4625.

## Prepare

- Enable Remote Desktop on the Windows VM and allow it only from the lab network.
- Create a disposable `<TEST_USER>` account that is allowed to use Remote Desktop.
- Take a snapshot. The account may lock during the test if a lockout policy is active.

## Simulate

On Kali:

```bash
seq -f "wrong-password-%g" 1 15 > lab-passwords.txt
hydra -l <TEST_USER> -P lab-passwords.txt -t 1 rdp://<WINDOWS_IP>
```

The list deliberately leaves out the real password, so the attack should fail.

## Detect

```spl
index=windows source="WinEventLog:Security" EventCode=4625
| eval target_user=mvindex(Account_Name,-1)
| bin _time span=5m
| stats count AS failures values(target_user) AS target_users BY _time, host, Source_Network_Address
| where failures >= 10
```

Tune the threshold to what is normal in your environment.

## Investigate

**Did the attacker get in?** Look for a successful logon from the same source:

```spl
index=windows source="WinEventLog:Security" (EventCode=4624 OR EventCode=4625)
| eval target_user=mvindex(Account_Name,-1)
| stats count(eval(EventCode=4625)) AS failures count(eval(EventCode=4624)) AS successes min(_time) AS first_seen max(_time) AS last_seen BY Source_Network_Address, target_user
| where failures > 0
| convert ctime(first_seen) ctime(last_seen)
```

**Does the network log agree?** Sysmon should show inbound connections to port 3389:

```spl
index=sysmon EventCode=3 DestinationPort=3389 | stats count BY SourceIp, DestinationIp, Image
```

| Pattern | Reading |
|---|---|
| One source, one user, many failures in a short time | Password guessing |
| One source, many users, few failures each | Possible password spraying |
| A few failures, then success, confirmed by the user | Likely a forgotten password |
| Many failures, then success, not explained | Treat as a compromised account and escalate |

## Respond

Block the source, check the account for a lockout or successful logon, reset the password if it may be exposed, and restrict RDP access.
