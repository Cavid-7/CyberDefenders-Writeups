# MITRE ATT&CK Mapping

Only behavior observed in the capture is mapped.

| Tactic | Technique ID & Name | Observed Activity in Lab |
|---|---|---|
| Reconnaissance | T1595.003 Active Scanning: Wordlist Scanning | `gobuster` directory brute-forcing from `111.224.180.128` (Q2) |
| Initial Access | T1190 Exploit Public-Facing Application | Stored XSS through the review form on `/reviews.php` (Q3) |
| Execution | T1059.007 Command and Scripting Interpreter: JavaScript | Injected script executed in the administrator's browser (Q3, Q4) |
| Credential Access | T1539 Steal Web Session Cookie | Payload reads `document.cookie` and sends it to the attacker (Q3, Q5) |
| Lateral Movement | T1550.004 Use Alternate Authentication Material: Web Session Cookie | Stolen administrator session used for admin-area access (Q5, Q6); lab question wording, not verified per request |
| Discovery | T1087.001 Account Discovery: Local Account | Path traversal request for `/etc/passwd` via `log_viewer.php` (Q6, Q7) |
