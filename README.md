# CyberDefenders-Writeups

Structured write-ups of SOC, DFIR and Network Forensics labs from [CyberDefenders](https://cyberdefenders.org/). Each lab is documented as an investigation report: methodology, attack timeline, MITRE ATT&CK mapping, IOCs, detection rules and remediation guidance.

## Labs

| # | Lab Name | Category | Key Focus / MITRE Tactics | Tools Used | Difficulty |
|---|----------|----------|---------------------------|------------|------------|
| 1 | [XXE Infiltration](./XXE-Infiltration/) | Network Forensics | XXE Injection; Reconnaissance, Initial Access, Credential Access, Persistence | Wireshark, Brim | Easy |
| 2 | [RetailBreach](./RetailBreach/) | Network Forensics | Directory brute-forcing, Stored XSS, Session hijacking, Path traversal; Reconnaissance, Initial Access, Execution, Credential Access, Discovery, Lateral Movement | Wireshark, NetworkMiner, Brim | Easy |

## Lab Directory Structure

    <Lab-Name>/
    ├── README.md                 Lab overview, executive summary, tools, index
    ├── writeup.md                Step-by-step investigation and answers
    ├── attack-timeline.md        Chronological attacker activity (UTC)
    ├── mitre-attack-mapping.md   MITRE ATT&CK tactics and techniques
    ├── recommendations.md        Blue Team remediation and hardening
    ├── IOCs/                     Indicators of Compromise
    ├── detection/                Sigma / Snort / Suricata / YARA rules
    ├── filters/                  Wireshark, TShark, Zeek/Brim, SIEM queries
    └── images/                   Supporting screenshots

## Scope and Disclaimer

- This repository contains analysis documentation only.
- Original challenge files (`.pcap`, `.zip`, disk/memory images, samples) are **not** included. Obtain them from the lab provider.
- Content is for educational and defensive purposes.

## Author

Cavid, aspiring SOC Analyst / DFIR Investigator.


