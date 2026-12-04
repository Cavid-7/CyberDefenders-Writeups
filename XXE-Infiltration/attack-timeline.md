# Attack Timeline

All times UTC (Wireshark time display: UTC Date and Time of Day; HTTP `Date` headers are GMT). Attacker: `210.106.114.183`. Victim: `50.239.151.185`.

| Timestamp (UTC) | Event / Phase | Source -> Destination | Technical Details |
|---|---|---|---|
| ≈ 2024-05-31 11:47:06 (derived from capture-relative time) | Reconnaissance: TCP SYN port scan | 210.106.114.183 -> 50.239.151.185 | Victim answered SYN-ACK from ports 80 and 3306 (frames 43, 51); highest open port 3306 |
| 2024-05-31 11:47:24 - 11:47:25 | MySQL login attempts (before XXE) | 210.106.114.183 -> 50.239.151.185:3306 | 7 `mysql.login_request` packets (frames 20308-20679); outcome not reviewed |
| 2024-05-31 11:55:09 | Initial Access: first XXE probe | 210.106.114.183 -> 50.239.151.185:80 | `POST /review/upload.php`, `TheGreatGatsby.xml`, entity `file:///etc/passwd`, `200 OK` with empty body (tcp.stream 10459) |
| 2024-05-31 12:03:12 | Credential disclosure via XXE | 210.106.114.183 -> 50.239.151.185:80 | `ToKillaMockingbird.xml`, entity `file:///var/www/html/config.php`; response leaked DB host, name, user and password (tcp.stream 10462) |
| 2024-05-31 12:08:49 | Direct MySQL access | 210.106.114.183:44984 -> 50.239.151.185:3306 | First `mysql.login_request` after disclosure (frame 88348) |
| 2024-05-31 12:15:42 | Web shell staging | 210.106.114.183 -> 50.239.151.185:80 | `PrideandPrejudice.xml` (frame 88410) with parameter entity referencing `http://203.0.113.15/booking.php` and `php://filter` base64 wrapper (tcp.stream 10464) |
| 2024-05-31 12:16:23 | Further MySQL access | 210.106.114.183:34932 -> 50.239.151.185:3306 | `mysql.login_request` (frame 88422) |
