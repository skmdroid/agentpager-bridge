# agentpager

Approve what your AI coding agents want to do, reply, and hear results — on your Android phone.

[![npm](https://img.shields.io/npm/v/@cosmovex/agentpager)](https://www.npmjs.com/package/@cosmovex/agentpager)
[![Play Store](https://img.shields.io/badge/Android-AgentPager-green?logo=google-play)](https://play.google.com/store/apps/details?id=com.cosmovex.agentpager)

```bash
npx @cosmovex/agentpager
```

A QR code appears. Scan it in the [AgentPager Android app](https://play.google.com/store/apps/details?id=com.cosmovex.agentpager). Your sessions show up in a few seconds.

## Why

Claude Code's built-in Remote Control push notifications [fail silently on Android for many users](https://github.com/anthropics/claude-code/issues/106484) — the tool reports `Mobile push requested` but nothing arrives. This bridge uses its own delivery path and doesn't share that failure.

## What it does

- **Continues the sessions you already have.** Claude Code and Codex are driven natively, so the phone picks up the session you started at your desk, with its history.
- **Every other agent through the Agent Client Protocol (ACP):** Gemini CLI, OpenCode (including DeepSeek), Qwen Code, Goose. Installed agents are detected automatically.
- **Forwards every permission prompt to your phone.** Destructive commands — push, delete, deploy — need a press-and-hold there. Nothing is auto-approved.
- **Notifies you** when an agent needs you, finishes, or fails.
- **Budget hard stop.** Set a spend ceiling; the bridge blocks tool calls the moment the limit is crossed, before the agent can keep spending.

## Supported agents

Claude Code · Codex · Gemini CLI · OpenCode · Qwen Code · Goose · Cursor CLI · GitHub Copilot CLI · Kiro CLI · Cline · Factory Droid · Kimi CLI · Mistral Vibe · OpenHands · Pi.

## Notify from any script

```bash
agentpager notify "AAB built"                      # a notification on your phone
agentpager ask "Deploy build 412 to prod?"         # waits for you, up to 10 minutes
agentpager ask "Drop the staging DB?" --danger     # needs press-and-hold on the phone
agentpager ask "Ship it?" --timeout 30s            # 90s · 5m · 2h · bare number = seconds
```

`ask` exit codes:

| Code | Meaning |
|---|---|
| `0` | approved |
| `1` | denied |
| `2` | nobody answered — no phone paired, bridge not running, or deadline passed |

```bash
npm run build && agentpager ask "Ship it?" && ./deploy.sh
```

## Hook examples

### Claude Code — notify on session stop

Add to `~/.claude/settings.json`:

```json
{
  "hooks": {
    "Stop": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "agentpager notify \"Claude finished: $(echo $CLAUDE_SESSION_ID | cut -c1-8)\""
          }
        ]
      }
    ]
  }
}
```

### Claude Code — ask before destructive commands

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "agentpager ask \"Allow: $CLAUDE_TOOL_INPUT_COMMAND?\" --danger || exit 1"
          }
        ]
      }
    ]
  }
}
```

### Shell script — guard a deploy

```bash
#!/bin/bash
set -e
npm run build
agentpager ask "Build passed. Deploy to prod?" || { echo "Denied"; exit 1; }
./deploy.sh
agentpager notify "Deployed ✓"
```

## Diagnosis

```bash
agentpager doctor      # what was found, what was tried, and why something is missing
```

## Setup

1. Install [AgentPager](https://play.google.com/store/apps/details?id=com.cosmovex.agentpager) on your Android phone.
2. Run `npx @cosmovex/agentpager` on your computer.
3. Scan the QR code with the app.

No account required. No VPN. No port forwarding. End-to-end encrypted.

## Privacy

- The relay sees only encrypted payloads; it cannot read session content.
- Nothing leaves your machine that you don't send.
- No account signup. The QR code is a short-lived one-time pairing token.

## Links

- [Android app on Play Store](https://play.google.com/store/apps/details?id=com.cosmovex.agentpager)
- [npm package](https://www.npmjs.com/package/@cosmovex/agentpager)
- [cosmovexapps.com](https://cosmovexapps.com)
