# Caretaky MCP

Use **Caretaky**, the Mac cleaner by Busy Road, from your AI app: Claude, Claude Code, Codex, Cursor, VS Code, Gemini CLI, Copilot and any other app that runs local MCP servers. Ask it to free up space, find old files you could remove, tidy your Downloads, explain what's using memory or check your battery and SSD, and undo anything. Caretaky does the work with its own safety rules, and nothing an AI suggests is removed until you approve it.

Five ready-made prompts come with it, in your AI app's prompt menu: Free up 50 GB, Find what I can safely remove, Get my Mac ready for a big project, Is my Mac healthy? and Tidy my Downloads.

Needs Caretaky (https://www.caretaky.com) with Pro on the Mac. Caretaky's own Settings finds the AI apps on your Mac and connects each with one switch; this repository is for app directories and for installing by hand.

## What's here

- `plugins/caretaky/`: the Claude plugin (MCP server plus ready-made commands). In Claude Code: `/plugin marketplace add zahediamrei/caretaky-mcp`, then `/plugin install caretaky@brcl`.
- `mcpb/`: the MCP Bundle for Claude Desktop and other apps that install `.mcpb` files. Releases carry the packed `.mcpb`.
- `server.json`: the entry for the official MCP Registry (`io.github.zahediamrei/caretaky`).

## What runs

One small script, `caretaky-mcp`, finds Caretaky on your Mac, checks with macOS `codesign` that it's the real app signed by its developer, and starts the MCP server inside it. The server talks only to the Caretaky app on your Mac. Nothing is sent anywhere, and your AI app sees names, sizes, dates and owning apps, never what's inside files.

Privacy: https://www.caretaky.com/privacy

## Licence

MIT for the files in this repository. Caretaky itself is a paid app by Busy Road Creative Limited.
