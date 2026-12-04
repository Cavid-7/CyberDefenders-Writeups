# Indicators of Compromise

## Network Indicators

| Type | Value | Context |
|---|---|---|
| IPv4 | `210.106.114.183` | Attacker: port scan, XXE uploads, MySQL logins |
| IPv4 | `203.0.113.15` | Host named in the `booking.php` entity URL (role unconfirmed) |
| IPv4 (victim) | `50.239.151.185` | Targeted host: ports 80 and 3306 exposed |
| Hostname | `pageturner4books.net` | Targeted web site |
| URI | `/review/upload.php` | XXE-vulnerable upload endpoint |
| Port | `3306/tcp` | MySQL exposed to the attacker |

## Host and File Indicators

| Type | Value | Context |
|---|---|---|
| Filename | `TheGreatGatsby.xml` | First malicious XML (reads `/etc/passwd`) |
| Filename | `ToKillaMockingbird.xml` | Second malicious XML (reads `config.php`) |
| Filename | `PrideandPrejudice.xml` | Third malicious XML (references `booking.php`) |
| Filename | `booking.php` | Web shell |
| Path | `/var/www/html/config.php` | Disclosed configuration file |
| Path | `/etc/passwd` | Read via XXE |

## Attacker Artifacts

| Type | Value |
|---|---|
| User-Agent | `Mozilla/5.0 (X11; Linux x86_64; rv:109.0) Gecko/20100101 Firefox/115.0` |
| Payload marker | `<!DOCTYPE foo [ <!ENTITY xxe SYSTEM "file:///..."> ]>` |
| Payload marker | `php://filter/read=convert.base64-encode/resource=` |
| Compromised credential | Database account `webuser` (password: `[REDACTED]`, rotate immediately) |
