\# Exercise 3 – Antivirus and EDR Testing



\## Overview



The purpose of this exercise is to investigate how endpoint

security solutions detect and respond to known antivirus test

signatures.



I used Python to automate the creation of a harmless EICAR

test file and PowerShell to retrieve security events from

Microsoft Defender Antivirus.



The exercise also demonstrates how file hashes, threat

intelligence and security telemetry can be used to investigate

and verify security events.



\## Environment and Tools



| Component | Purpose |

|---|---|

| Windows 11 Pro | Operating system |

| Python 3.15.2 | Test automation |

| PowerShell 7 | Security event retrieval |

| Microsoft Defender Antivirus | Threat detection and remediation |

| Windows Event Viewer | Manual log investigation |

| VirusTotal | Threat intelligence and hash verification |

| Git and GitHub | Version control and documentation |



\## Files in this Directory



| File | Description |

|---|---|

| `av-test.py` | Python script for antivirus testing |

| `get-telemetry.ps1` | PowerShell script for Defender event retrieval |

| `dump.png` | Screenshot documenting the test results |

| `README.md` | Exercise documentation and findings |



\## Usage



Run the following commands from the `3-mini-edr` directory

using PowerShell.



\### 1. Run the antivirus test



```powershell

python av-test.py

```



The Python script performs the following operations.



1\. Identifies the operating system.

2\. Prevents further execution on unsupported operating systems.

3\. Calculates the SHA-256 hash of the EICAR test signature.

4\. Generates a VirusTotal lookup URL.

5\. Creates a test file in the user's Downloads directory.

6\. Waits three seconds for the antivirus response.

7\. Attempts to read the test file and reports the result.



\### 2. Retrieve security telemetry



```powershell

.\\get-telemetry.ps1

```



The PowerShell script retrieves up to four recent matching

events from the Microsoft Defender Operational log.



| Event ID | Description |

|---|---|

| 1116 | Threat detected |

| 1117 | Remediation action taken |



The script displays the timestamp, event ID and complete

event message.



\## Threat Intelligence



The SHA-256 hash was calculated before writing the test file

to disk.



\*\*SHA-256\*\*



```text

275a021bbfb6489e54d471899f7db9d1663fc695ec2fe2a2c4538aabf651fd0f

```



\[VirusTotal analysis](https://www.virustotal.com/gui/file/275a021bbfb6489e54d471899f7db9d1663fc695ec2fe2a2c4538aabf651fd0f)



At the time of testing, 66 out of 68 security engines

flagged the EICAR test signature.



\## Test Results



\### Microsoft Defender Detection



| Property | Recorded value |

|---|---|

| Test date | 2026-12-22 |

| Test file | AV-TEST-NOT-DANGEROUS.txt |

| Threat name | Virus:DOS/EICAR\_Test\_File |

| Threat ID | 2147519003 |

| Severity | Severe |

| Category | Virus |

| Detection source | Real-Time Protection |

| Process | python.exe |

| Action | Quarantine |

| Action status | No additional actions required |

| Error code | 0x00000000 |

| Action successful | True |



\### Event Timeline



| Time | Event ID | Description |

|---|---|---|

| 20:32:37 | 1116 | EICAR test signature detected |

| 20:33:01 | 1117 | Successful quarantine recorded |



Both events were verified manually through Windows Event

Viewer and programmatically using PowerShell.



\## Observations and Troubleshooting



During execution, the Python script successfully created

the test file. When attempting to read it after the

three-second delay, the script received the following error.



```text

\[Errno 22] Invalid argument

```



The exception was caught by the script's error handling.



The error occurred at the same time as the recorded Defender

detection. Although this suggests a connection, the Python

error alone does not establish its exact cause.



Further investigation through Event Viewer and PowerShell

confirmed that Microsoft Defender had detected the EICAR

signature and successfully quarantined the file.



\## Evidence



The following screenshot contains the Python execution,

PowerShell telemetry, Microsoft Defender detection and

VirusTotal analysis.



Personal identifiers have been redacted.



!\[Antivirus test and Defender telemetry](dump.png)



\## Lessons Learned



This exercise demonstrated the importance of correlating

application behaviour with security logs when investigating

potential security incidents.



I gained practical experience in:



\- Operating system detection using Python.

\- SHA-256 hash calculation.

\- File handling and exception management.

\- Threat intelligence verification.

\- Windows security event analysis.

\- Security monitoring automation using PowerShell.



\## Security Considerations



The EICAR test signature is a harmless standardised antivirus

test file designed to trigger security software.



The test was performed on a personally owned computer with

antivirus protection enabled throughout the exercise.



Antivirus testing should only be conducted in authorised

environments where potential security alerts are understood.

