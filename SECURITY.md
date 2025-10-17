Security & Privacy

Redaction
- All assistant tool inputs pass through a simple redaction layer masking API keys and client names.

Audit log
- Interactions table designed to store redacted inputs, outputs, and tool_calls; wire insertion where needed.

Local-only mode
- Set `LOCAL_ONLY=true` to prevent outbound calls; embedder falls back to zero vectors.

Secrets
- Read from ENV at runtime; no secrets in repo. Fail fast with clear messages in runtime.exs.

