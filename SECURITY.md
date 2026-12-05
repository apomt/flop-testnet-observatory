# Security and data scope

The portable dashboard has no wallet connection, signing, credential input, background update or network request. It is assembled from an allowlist of aggregate fields, and a Content Security Policy prevents external subresource and network access. The two visible source links navigate to public sites only when selected.

Do not append local workspace state, SSH settings, wallet exports, signatures, webhook configuration, API keys, logs or response archives to a release. The private workbench is not part of this candidate. Treat historical chain data as public evidence. The visibility of a transfer does not establish ownership or malicious activity.
