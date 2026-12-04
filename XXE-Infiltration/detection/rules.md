# Detection Rules (Suricata)

Deploy on the sensor in front of the web server. Adjust `$HOME_NET` and SIDs to your environment.

## XXE in HTTP uploads

```text
alert http $EXTERNAL_NET any -> $HOME_NET any (msg:"XXE - external entity declaration in HTTP request body"; flow:established,to_server; http.method; content:"POST"; http.request_body; content:"<!DOCTYPE"; nocase; content:"<!ENTITY"; nocase; content:"SYSTEM"; nocase; classtype:web-application-attack; sid:1000001; rev:1;)

alert http $EXTERNAL_NET any -> $HOME_NET any (msg:"XXE - file:// entity in HTTP request body"; flow:established,to_server; http.method; content:"POST"; http.request_body; content:"<!ENTITY"; nocase; content:"file:///"; nocase; classtype:web-application-attack; sid:1000002; rev:1;)

alert http $EXTERNAL_NET any -> $HOME_NET any (msg:"XXE - php://filter wrapper in HTTP request body"; flow:established,to_server; http.method; content:"POST"; http.request_body; content:"php://filter"; nocase; classtype:web-application-attack; sid:1000003; rev:1;)
```

## Exposed database service

```text
alert tcp $EXTERNAL_NET any -> $HOME_NET 3306 (msg:"Policy - external connection attempt to MySQL"; flags:S; classtype:policy-violation; sid:1000004; rev:1;)
```

## Web shell hunting (IOC-based, low confidence)

```text
alert http $EXTERNAL_NET any -> $HOME_NET any (msg:"IOC - request referencing booking.php"; flow:established,to_server; http.uri; content:"booking.php"; nocase; classtype:trojan-activity; sid:1000005; rev:1;)
```
