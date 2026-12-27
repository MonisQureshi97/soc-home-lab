@echo off
rem Harmless stand-in for a phishing attachment. It only writes soc-lab-marker.txt to %TEMP%.
rem Decoded command:
rem   Set-Content -Path (Join-Path $env:TEMP 'soc-lab-marker.txt') -Value 'SOC lab simulation'
powershell.exe -NoProfile -EncodedCommand UwBlAHQALQBDAG8AbgB0AGUAbgB0ACAALQBQAGEAdABoACAAKABKAG8AaQBuAC0AUABhAHQAaAAgACQAZQBuAHYAOgBUAEUATQBQACAAJwBzAG8AYwAtAGwAYQBiAC0AbQBhAHIAawBlAHIALgB0AHgAdAAnACkAIAAtAFYAYQBsAHUAZQAgACcAUwBPAEMAIABsAGEAYgAgAHMAaQBtAHUAbABhAHQAaQBvAG4AJwA=
