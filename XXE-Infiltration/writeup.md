# XXE-Infiltration: Investigation Write-up

## Scenario

An automated alert detected unusual XML data being processed by the server, suggesting a potential XXE injection attack. The goal is to analyze the provided PCAP to identify how the attacker gained access and what actions they took.

**Key hosts:** attacker `210.106.114.183`, victim `50.239.151.185`.

---

## Q1. Highest-numbered open TCP port

**Question:** During the attacker's port scan, what is the highest-numbered TCP port that responded as open on the victim host? (Hint: in a SYN scan, the victim's SYN-ACK source port is the open port.)

**Investigative thought process:** In a TCP SYN scan, a closed port answers with RST, while an open port answers with SYN-ACK. Filtering for SYN-ACK packets sent by the victim (`50.239.151.185`) to the attacker (`210.106.114.183`) lists the open ports in the `Source Port` column. Sorting that column in descending order puts the highest-numbered open port at the top.

```text
tcp.flags.syn == 1 && tcp.flags.ack == 1
```

![Q1 - Open ports from SYN-ACK responses](./images/q1-open-ports.png)

| Field | Value |
|---|---|
| Victim (scanned host) | 50.239.151.185 |
| Attacker | 210.106.114.183 |
| Evidence | SYN-ACK (`0x012`) from source port 3306 (frame 51) |
| Other open port observed | 80 (HTTP) |

> **Answer:** `3306` (MySQL)

---

## Q2. Vulnerable PHP script URI

**Question:** What is the complete URI of the PHP script vulnerable to XXE injection?

**Investigative thought process:** XXE requires an endpoint that accepts and parses attacker-supplied XML. Filtering for HTTP POST requests surfaces uploads and form submissions. Following the HTTP stream of the suspicious upload shows a multipart request to `/review/upload.php` carrying an XML file whose DOCTYPE declares an external entity (`file:///var/www/html/config.php`). The `200 OK` response reflects the file contents, confirming the parser resolves external entities.

```text
http.request.method == "POST"
tcp.stream eq 10462
```

![Q2 - Vulnerable PHP script request](./images/q2-vulnerable-script.png)

| Field | Value |
|---|---|
| Method / URI | `POST /review/upload.php` |
| Host | `pageturner4books.net` |
| Full URL | `http://pageturner4books.net/review/upload.php` |
| Referer | `http://pageturner4books.net/review/form.html` |
| Server | Apache/2.4.58 (Ubuntu) |
| Response time (server `Date` header) | Fri, 31 May 2024 12:03:12 GMT |

> **Answer:** `/review/upload.php`

---

## Q3. First malicious XML file

**Question:** What is the name of the first malicious XML file uploaded by the attacker?

**Investigative thought process:** Listing all POST requests to `/review/upload.php` in chronological order shows the upload sequence. Following the earliest stream (`tcp.stream eq 10459`) reveals a multipart upload of `TheGreatGatsby.xml` whose DOCTYPE declares an external entity pointing to `file:///etc/passwd`. The server returned an empty `200 OK`, so this request acted as the attacker's first probe of the XXE flaw. The next upload, `ToKillaMockingbird.xml`, targeted `/var/www/html/config.php` roughly eight minutes later.

```text
http.request.method == "POST"
tcp.stream eq 10459
```

![Q3 - First malicious XML upload](./images/q3-first-xml.png)

| Field | Value |
|---|---|
| Filename | `TheGreatGatsby.xml` |
| Request | `POST /review/upload.php` |
| XXE payload target | `file:///etc/passwd` |
| Response | `200 OK`, `Content-Length: 0` |
| Server `Date` header | Fri, 31 May 2024 11:55:09 GMT |

> **Answer:** `TheGreatGatsby.xml`

---

## Q4. Web app configuration file read

**Question:** What is the name of the web app configuration file the attacker read?

**Investigative thought process:** After the initial `/etc/passwd` probe, the attacker uploaded a second XML file (`ToKillaMockingbird.xml`). Following its HTTP stream (`tcp.stream eq 10462`) shows an external entity pointing to `file:///var/www/html/config.php`. The server resolved the entity and returned the PHP source of the file in the response body, exposing the database connection variables used by the web application.

```text
tcp.stream eq 10462
```

![Q4 - Configuration file disclosure](./images/q4-config-file.png)

| Field | Value |
|---|---|
| Uploaded file | `ToKillaMockingbird.xml` |
| XXE payload target | `file:///var/www/html/config.php` |
| Response | `200 OK`, `Content-Length: 299` |
| Server `Date` header | Fri, 31 May 2024 12:03:12 GMT |
| Disclosed content | Database host, name, user and password variables |

> **Answer:** `config.php`

---

## Q5. Compromised database user password

**Question:** What is the password for the compromised database user?

**Investigative thought process:** The `200 OK` response to the `ToKillaMockingbird.xml` upload (`tcp.stream eq 10462`) reflects the PHP source of `config.php` inside the `<foo>` element. The file defines the application's MySQL connection variables, including the database user and password in cleartext. Because MySQL (`3306`) was reachable from the attacker (see Q1), these credentials allowed direct database access.

```text
tcp.stream eq 10462
```

![Q5 - Credentials exposed in server response](./images/q5-db-password.png)

| Variable | Value |
|---|---|
| `$db_host` | `localhost` |
| `$db_name` | `pageturner` |
| `$db_user` | `webuser` |
| `$db_pass` | `Winter2024` |

> **Answer:** `Winter2024` (user: `webuser`)

---

## Q6. First subsequent MySQL connection (UTC)

**Question:** After the configuration file was exposed, what is the timestamp (UTC) of the attacker's first subsequent MySQL connection?

**Investigative thought process:** The configuration file was disclosed at `12:03:12 UTC` (Q4/Q5). The lab-provided display filter lists all MySQL login handshakes. With the time display set to UTC (`View > Time Display Format > UTC Date and Time of Day`), the requests at `11:47:24` predate the disclosure and are excluded. The first login request after `12:03:12` is frame `88348`, immediately preceded by the `3306` SYN-ACK (frame `88344`) seen in Q1. The attacker connected directly to MySQL from the same external address.

```text
mysql.login_request
```

![Q6 - First MySQL login request](./images/q6-mysql-login.png)

| Frame | Time (UTC) | Source -> Destination | Note |
|---|---|---|---|
| 20308-20679 | 2024-05-31 11:47:24 | 210.106.114.183 -> 50.239.151.185:3306 | Before config disclosure, excluded |
| **88348** | **2024-05-31 12:08:49.165156** | 210.106.114.183:44984 -> 50.239.151.185:3306 | **First login after disclosure** |
| 88422 | 2024-05-31 12:16:23.718516 | 210.106.114.183:34932 -> 50.239.151.185:3306 | Later login |

> **Answer:** `2024-05-31 12:08` (frame 88348, 12:08:49 UTC)

---

## Q7. Uploaded web shell

**Question:** What is the name of the web shell the attacker uploaded for remote code execution and persistence?

**Investigative thought process:** After the first MySQL login (Q6), a third XML upload appears in `tcp.stream eq 10464`. The file `PrideandPrejudice.xml` defines a parameter entity that references `http://203.0.113.15/booking.php` and wraps it in a `php://filter/read=convert.base64-encode` resource. The server answered `200 OK` at `12:15:42 GMT` with a 22-byte body. The PHP file named in this payload is `booking.php`, the attacker-supplied script for remote code execution and persistence.

```text
tcp.stream eq 10464
```

![Q7 - Web shell upload](./images/q7-webshell.png)

| Field | Value |
|---|---|
| Uploaded XML | `PrideandPrejudice.xml` |
| Entity target | `http://203.0.113.15/booking.php` |
| Technique | Parameter entity + `php://filter` base64 wrapper |
| Upload frame | `88410`, 2024-05-31 12:15:42.211581 |
| Host named in entity URL | `203.0.113.15` (packet-level victim address in this capture: `50.239.151.185`) |
| Response | `200 OK`, `Content-Length: 22` |
| Server `Date` header | Fri, 31 May 2024 12:15:42 GMT |

> **Answer:** `booking.php`
