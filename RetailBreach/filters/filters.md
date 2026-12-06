# Filters and Queries Used

| Q | Tool | Query | Purpose |
|---|---|---|---|
| 1 | Wireshark | `Statistics > Endpoints > IPv4` | Identify participating hosts and the top talker |
| 1 | Wireshark | `ip.addr == 111.224.180.128 && http` | Confirm attacker-to-server HTTP traffic (attacker `111.224.180.128`, server `73.124.17.52`) |
| 2 | Wireshark | `ip.src == 111.224.180.128 && http` | Spot high-rate automated requests and `User-Agent` of the brute-forcing tool |
| 3 | Wireshark | `ip.src == 111.224.180.128 && http contains "script"` | Find the POST request carrying the XSS payload |
| 3 | CyberChef | `URL Decode` | Decode the `review` parameter value |
| 4 | Wireshark | `ip.src == 135.143.142.5 && http contains "reviews.php"` | Find the administrator's first visit after the injection (frame 10106) |
| 5 | Wireshark | `Frame 10106 > Follow > HTTP Stream` | Read the session ID in the `Cookie` header |
| 6 | Wireshark | `ip.src == 111.224.180.128 && http && frame.number > 10106` | List attacker requests after the session theft (frame 10270) |
| 7 | Wireshark | `ip.src == 111.224.180.128 && http && frame.number > 10106` | Read the `file` parameter payload |
