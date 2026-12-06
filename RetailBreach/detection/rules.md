# Detection Rules

Deploy Suricata rules on the sensor in front of the web server. Adjust `$HOME_NET`, `$EXTERNAL_NET` and SIDs to your environment.

## Suricata

```text
alert http $EXTERNAL_NET any -> $HOME_NET any (msg:"WEB-ATTACK XSS cookie exfiltration payload in request body"; flow:established,to_server; http.request_body; content:"document.cookie"; nocase; content:"fetch"; nocase; classtype:web-application-attack; sid:1000101; rev:1;)

alert http $EXTERNAL_NET any -> $HOME_NET any (msg:"WEB-ATTACK Script tag in request body"; flow:established,to_server; http.request_body; pcre:"/(<|%3C)script/i"; classtype:web-application-attack; sid:1000102; rev:1;)

alert http $EXTERNAL_NET any -> $HOME_NET any (msg:"WEB-ATTACK Path traversal against log_viewer.php"; flow:established,to_server; http.uri; content:"log_viewer.php"; nocase; pcre:"/(\.\.\/|%2e%2e(%2f|\/))/i"; classtype:web-application-attack; sid:1000103; rev:1;)

alert http $EXTERNAL_NET any -> $HOME_NET any (msg:"WEB-ATTACK Request for /etc/passwd"; flow:established,to_server; http.uri; pcre:"/etc(\/|%2f)passwd/i"; classtype:web-application-attack; sid:1000104; rev:1;)

alert http $EXTERNAL_NET any -> $HOME_NET any (msg:"RECON gobuster User-Agent"; flow:established,to_server; http.user_agent; content:"gobuster"; nocase; classtype:web-application-attack; sid:1000105; rev:1;)

alert http $HOME_NET any -> $EXTERNAL_NET any (msg:"RECON Possible directory brute force (404 burst)"; flow:established,to_client; http.stat_code; content:"404"; threshold:type threshold, track by_dst, count 50, seconds 10; classtype:attempted-recon; sid:1000106; rev:1;)
```

## Sigma (web server access logs)

```yaml
title: Path Traversal Attempt Against log_viewer.php
id: 6f1c8e5a-3b6d-4f0b-9a72-0c1d5b7e2a41
status: experimental
description: Detects directory traversal sequences in requests to log_viewer.php
logsource:
  category: webserver
detection:
  selection_script:
    cs-uri-stem|endswith: 'log_viewer.php'
  selection_traversal:
    cs-uri-query|contains:
      - '../'
      - '..%2f'
      - '%2e%2e%2f'
  condition: selection_script and selection_traversal
falsepositives:
  - Legitimate relative paths in log viewer parameters (unlikely)
level: high
tags:
  - attack.discovery
  - attack.t1087.001
```
