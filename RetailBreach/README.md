# RetailBreach

## Lab Metadata

| Field | Value |
|---|---|
| Platform | [CyberDefenders](https://cyberdefenders.org/) |
| Lab | RetailBreach |
| Category | Network Forensics |
| Difficulty | Easy |
| Tactics | Reconnaissance, Initial Access, Execution, Credential Access, Discovery, Lateral Movement |
| Tools Used | Wireshark, NetworkMiner, Brim |
| Evidence | Network capture (PCAP), not included in this repository |

## Executive Summary

ShopSphere, an online retail platform, reported unusual late-night administrative logins alongside customer complaints about account anomalies. Analysis of the capture shows an external attacker (`111.224.180.128`) enumerating the web server (`73.124.17.52`) with `gobuster`, then injecting a JavaScript payload through the review form stored on `/reviews.php`. When the administrator (`135.143.142.5`) opened the page at `2024-03-29 12:09:50 UTC`, the payload read the session cookie and sent it to the attacker. The attacker then abused the path traversal flaw in `/admin/log_viewer.php` (`file=../../../../../etc/passwd`) to read a sensitive system file.

## Tools Used

| Tool | Purpose |
|---|---|
| Wireshark | Packet analysis, display filters, HTTP stream reconstruction |
| NetworkMiner | Host and session overview of the capture |
| Brim | Fast PCAP search |
| CyberChef | URL decoding of the XSS payload |

## Index

| File | Description |
|---|---|
| [writeup.md](./writeup.md) | Step-by-step investigation and answers |
| [attack-timeline.md](./attack-timeline.md) | Chronological attacker activity (UTC) |
| [mitre-attack-mapping.md](./mitre-attack-mapping.md) | MITRE ATT&CK mapping |
| [recommendations.md](./recommendations.md) | Blue Team remediation and hardening |
| [IOCs/](./IOCs/) | Indicators of Compromise |
| [detection/](./detection/) | Detection rules |
| [filters/](./filters/) | Wireshark queries |
| [images/](./images/) | Screenshots |
