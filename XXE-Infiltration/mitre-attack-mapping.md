# MITRE ATT&CK Mapping

Only behavior observed in the capture is mapped. Lab tags such as Privilege Escalation, Stealth and Exfiltration are not evidenced by Q1-Q7 and are not mapped here.

| Tactic | Technique ID & Name | Observed Activity in Lab |
|---|---|---|
| Reconnaissance | T1595 Active Scanning | SYN scan from `210.106.114.183` against the victim; ports 80 and 3306 responded open (Q1) |
| Initial Access | T1190 Exploit Public-Facing Application | XXE injection through XML upload at `/review/upload.php` (Q2, Q3) |
| Discovery | T1087.001 Account Discovery: Local Account | XXE entity read `/etc/passwd` (Q3) |
| Collection | T1005 Data from Local System | XXE entity read `/var/www/html/config.php` (Q4) |
| Credential Access | T1552.001 Unsecured Credentials: Credentials In Files | Database user and password disclosed in plaintext from `config.php` (Q5) |
| Persistence | T1505.003 Server Software Component: Web Shell | `booking.php` identified as the web shell (Q7); entity referenced it in the third upload |
