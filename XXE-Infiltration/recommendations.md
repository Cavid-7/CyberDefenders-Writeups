# Recommendations

Prioritized Blue Team remediation. Control references: NIST SP 800-53 Rev. 5; weakness reference: CWE-611; guidance: OWASP XXE Prevention Cheat Sheet.

| Priority | Action | Reference |
|---|---|---|
| Critical | Disable DTD and external entity processing in the XML parser of `/review/upload.php`; never pass `LIBXML_NOENT` or `LIBXML_DTDLOAD`; reject documents containing `<!DOCTYPE` | CWE-611, SI-10 |
| Critical | Treat the host as compromised: locate and remove `booking.php`, review the web root for other unexpected PHP files, preserve a forensic image | IR-4 |
| Critical | Rotate the exposed database credentials and any reused secrets | IA-5 |
| High | Restrict MySQL (`3306`) to localhost or an internal management network (`bind-address`, firewall) | SC-7 |
| High | Move configuration files and secrets out of the web root; restrict file permissions; use environment variables or a secrets manager | AC-6, SC-28 |
| High | Give the database user least privileges; remove the `FILE` privilege and set `secure_file_priv` | AC-6 |
| Medium | Validate uploads (type, size, content), store outside the web root and disable PHP execution in upload locations | SI-10, CM-7 |
| Medium | Apply egress filtering so the web server cannot fetch arbitrary external resources | SC-7 |
| Medium | Deploy the Suricata rules in `detection/` and add WAF rules for `<!DOCTYPE`, `<!ENTITY` and `php://filter` | SI-4 |
| Medium | Enable file integrity monitoring on the web root and alert on new `.php` files | SI-7 |
