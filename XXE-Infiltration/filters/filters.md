# Filters and Queries Used

| Q | Tool | Query | Purpose |
|---|---|---|---|
| 1 | Wireshark | `tcp.flags.syn == 1 && tcp.flags.ack == 1` | Victim SYN-ACK replies = open ports; sort `Source Port` descending |
| 1 | TShark | `tshark -r XXEInfiltration.pcap -Y "tcp.flags.syn==1 && tcp.flags.ack==1 && ip.src==50.239.151.185" -T fields -e tcp.srcport \| Sort-Object { [int]$_ } -Unique` | List unique open ports (PowerShell) |
| 2 | Wireshark | `http.request.method == "POST"` | List POST requests (uploads / form submissions) |
| 2 | Wireshark | `tcp.stream eq 10462` then Follow > HTTP Stream | Read the XXE upload request and response |
| 3 | Wireshark | `tcp.stream eq 10459` then Follow > HTTP Stream | Read the first XXE probe (`file:///etc/passwd`) |
| 4 | Wireshark | `tcp.stream eq 10462` then Follow > HTTP Stream | Read the XXE payload targeting `config.php` and the leaked response |
| 5 | Wireshark | `tcp.stream eq 10462` then Follow > HTTP Stream | Read the response body containing `$db_user` and `$db_pass` |
| 6 | Wireshark | `mysql.login_request` | List MySQL login handshakes; set time display to UTC and pick the first after 12:03:12 |
| 7 | Wireshark | `tcp.stream eq 10464` then Follow > HTTP Stream | Read the third XXE upload referencing `booking.php` |
