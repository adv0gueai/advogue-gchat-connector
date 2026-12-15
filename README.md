# Render deploy

Docker web service from this folder. Persistent disk mounted at /data (1 GB).

Env vars (set in Render, never in git):
- GOOGLE_OAUTH_CLIENT_ID, GOOGLE_OAUTH_CLIENT_SECRET (from ~/keys/advogue.env)
- FASTMCP_SERVER_AUTH_GOOGLE_JWT_SIGNING_KEY: random 64-char string, kept stable so sign-ins survive restarts
- WORKSPACE_EXTERNAL_URL=https://<service>.onrender.com
- GOOGLE_OAUTH_REDIRECT_URI=https://<service>.onrender.com/oauth2callback
- WORKSPACE_MCP_ALLOWED_HOSTS=<service>.onrender.com

Google client: add https://<service>.onrender.com/oauth2callback to Authorized redirect URIs.
Claude: Settings > Connectors > Add custom connector > https://<service>.onrender.com/mcp
