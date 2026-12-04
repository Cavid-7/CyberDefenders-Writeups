# XXE-Infiltration

## Lab Metadata

| Field | Value |
|---|---|
| Platform | [CyberDefenders](https://cyberdefenders.org/) |
| Lab | XXE Infiltration |
| Category | Network Forensics |
| Difficulty | Easy |
| Tactics | Reconnaissance, Initial Access, Persistence, Privilege Escalation, Stealth, Credential Access, Discovery, Collection, Exfiltration |
| Tools Used | Wireshark, Brim |
| Evidence | Network capture (PCAP), not included in this repository |

## Executive Summary

An automated alert flagged unusual XML data being processed by a web server. Analysis of the capture shows an external attacker (`210.106.114.183`) scanning the victim (`50.239.151.185`), which exposed HTTP (80) and MySQL (3306). The attacker then abused an XXE flaw in `/review/upload.php` through three XML uploads: a first probe reading `/etc/passwd` (11:55 UTC), a second reading `/var/www/html/config.php` and leaking the database credentials (12:03 UTC), and a third referencing `booking.php` (12:15 UTC). Between these, the attacker connected directly to MySQL on port 3306 using the leaked credentials (first login after disclosure at 12:08 UTC).

## Tools Used

| Tool | Purpose |
|---|---|
| Wireshark | Packet-level analysis, display filters, stream reconstruction |
| Brim | Fast PCAP search and log-style hunting |

## Index

| File | Description |
|---|---|
| [writeup.md](./writeup.md) | Step-by-step investigation and answers |
| [attack-timeline.md](./attack-timeline.md) | Chronological attacker activity (UTC) |
| [mitre-attack-mapping.md](./mitre-attack-mapping.md) | MITRE ATT&CK mapping |
| [recommendations.md](./recommendations.md) | Blue Team remediation and hardening |
| [IOCs/](./IOCs/) | Indicators of Compromise |
| [detection/](./detection/) | Detection rules |
| [filters/](./filters/) | Wireshark / Brim queries |
| [images/](./images/) | Screenshots |

