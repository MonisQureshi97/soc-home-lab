# Report outline: forgotten password, alert closed

> Practice scenario, not a record of a real incident. Copy the [template](template.md) and fill it in with events from your own lab.

**Situation:** Several failed logons for one user trigger the brute-force alert. The user had forgotten their password.

**Recreate it:** Enter a wrong password for the test account at least 10 times within five minutes, then sign in correctly. Watch for an account lockout.

## Evidence needed to close

| Question | Evidence |
|---|---|
| Who failed, from where, and how often? | 4625 events with user, source and logon type |
| Was the rate human? | Seconds or minutes between attempts, not a constant automated rate |
| Did the logon succeed, and from the same place? | Later 4624 from the usual source |
| Did the user confirm it? | Contact through a known phone number or in person |
| Did anything odd follow? | No unexpected processes or connections in Sysmon |

## Decision

**Close as a false positive** only when the user confirms the activity and the logs support it. If the user denies it, or the source is unfamiliar, escalate.
