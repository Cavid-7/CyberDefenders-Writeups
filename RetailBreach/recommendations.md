# Recommendations

Prioritized Blue Team remediation. References: OWASP XSS Prevention and Path Traversal guidance, CWE-79, CWE-22, NIST SP 800-53 Rev. 5.

| Priority | Action | Reference |
|---|---|---|
| Critical | Invalidate all active administrator sessions and rotate admin credentials; review admin activity since the first suspicious login | IA-5, IR-4 |
| Critical | Fix the stored XSS in the review form: contextual output encoding, input validation, and a Content Security Policy that blocks inline scripts and restricts outbound script destinations | CWE-79, SI-10 |
| Critical | Fix `/admin/log_viewer.php`: accept only allowlisted file names, resolve paths with `realpath` and enforce a fixed base directory, reject `../` sequences | CWE-22, SI-10 |
| High | Set `HttpOnly`, `Secure` and `SameSite` on session cookies so `document.cookie` cannot read them; regenerate session IDs after login and use short lifetimes | SC-23, CWE-1004 |
| High | Protect the admin area with MFA, an IP allowlist or VPN, and session binding checks | IA-2(1), AC-3 |
| High | Run the web application with least privilege and restrict read access to system files | AC-6 |
| Medium | Add WAF rules for XSS and traversal patterns, and rate-limit or block automated enumeration (`gobuster`, ffuf) | SC-7, SI-4 |
| Medium | Deploy the Suricata and Sigma rules in `detection/` and alert on bursts of 404 responses | SI-4, AU-6 |
| Medium | Review stored reviews and sanitize or remove malicious entries; add moderation for user-submitted content | SI-10 |
