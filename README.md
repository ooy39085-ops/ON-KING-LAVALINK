# ON KING LAVALINK

Dedicated Lavalink v4 node for the ON KING Discord music bot.

## Runtime

- Java 21
- Lavalink v4 (downloaded from the official Lavalink releases at image build time)
- YouTube source plugin 1.18.2
- Listens on `0.0.0.0` and uses the hosting provider's `SERVER_PORT` when supplied

## Deploy

Deploy this repository using a hosting option that supports the included **Dockerfile**.

Set these environment variables in the host panel (never commit real values):

| Variable | Required | Description |
| --- | --- | --- |
| `SERVER_PORT` | Provider-dependent | Public/internal port assigned by the host. |
| `LAVALINK_SERVER_PASSWORD` | Yes | Long random password shared with the ON KING bot as `LAVALINK_PASSWORD`. |

If the host does not provide `SERVER_PORT`, set it to the allocated application port. The service must expose that same TCP port publicly so the bot can reach it.

## Health check

After deployment, request:

`https://YOUR-HOST/v4/info`

Use the host's actual protocol and port. A successful response confirms the HTTP API is reachable; it does not by itself confirm audio playback.

## Security

- Keep the repository free of passwords, tokens, and personal credentials.
- Do not expose the Lavalink password in logs, screenshots, or public messages.
- Restrict inbound access to the bot host if the provider supports network allowlists.

## Notes

- Lavalink requires Java 17 or newer; this image uses Java 21.
- Spotify links need a separate metadata/search integration in the Discord bot or a Lavalink plugin. This initial node config enables YouTube search and playback; it does not claim native Spotify streaming.
- YouTube availability and rate limits are controlled by YouTube and its source implementation. Self-hosting removes a third-party node quota, but does not guarantee unlimited upstream playback.
