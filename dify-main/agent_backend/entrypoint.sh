#!/bin/sh
# DIFY_AGENT_SERVER_SECRET_KEY must be unpadded base64url of 32 bytes. Derive it from the generated secret.
if [ -z "$DIFY_AGENT_SERVER_SECRET_KEY" ]; then
  DIFY_AGENT_SERVER_SECRET_KEY=$(python -c 'import base64, hashlib, os; print(base64.urlsafe_b64encode(hashlib.sha256(os.environ["DIFY_AGENT_SERVER_SECRET"].encode()).digest()).rstrip(b"=").decode())')
  export DIFY_AGENT_SERVER_SECRET_KEY
fi
exec uvicorn dify_agent.server.app:app --host 0.0.0.0 --port 5050
