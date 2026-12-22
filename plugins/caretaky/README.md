# Caretaky for Claude

Clean and look after your Mac from Claude. This plugin connects Claude to **Caretaky**, a Mac app by Busy Road, so you can ask Claude to free up space, find old files you could remove, tidy your Downloads, explain what's using memory, or undo a clean, and Caretaky does the work with its own safety rules.

## What you need

- A Mac with **Caretaky** installed (https://www.caretaky.com) and **Caretaky Pro**. Every tool asks the app, and the app checks Pro on every request.
- Claude with this plugin installed.

## Commands

- `/caretaky:free-up-space [amount]`: frees space safely, Safe items first, asking before anything else.
- `/caretaky:find-removable [what]`: finds things you could remove and hands them to Caretaky's review list.
- `/caretaky:why-is-my-mac-slow`: memory, pressure and the apps using the most; quits apps only when you say so.
- `/caretaky:ready-for-big-project [amount]`: space, memory and leftovers, before a big job.
- `/caretaky:is-my-mac-healthy`: battery, SSD, memory, heat, security and free space, in plain words.
- `/caretaky:tidy-downloads`: a plan for where each file in Downloads goes; nothing moves until you say so, and every file can go back.

You can also just ask in your own words; Claude uses Caretaky's tools directly.

## How it keeps your files safe

- Caretaky refuses system files, other accounts, cloud files, your Keep list, the Photos and Music libraries, Mail and Messages, and anything needing admin.
- What Claude suggests waits in Caretaky's review list. Nothing moves until you approve it there, or tell Claude to move it.
- Moved items go to Caretaky's Quarantine for 7 days, with Restore. Claude can't empty what it suggested from the Quarantine; only you can, in Caretaky.
- Files open in an app are never moved. Every change is listed in Caretaky's History with Claude's name.

## What this plugin runs, sends and fetches

- It runs one small script, `bin/caretaky-mcp`, which finds Caretaky on your Mac (in Applications, or through Spotlight), checks with macOS `codesign` that it is the real Caretaky signed by its developer, and starts the MCP server inside the app.
- That server talks only to the Caretaky app on your Mac, over a local connection. Nothing is sent to us or anyone else.
- Claude sees file names, paths, sizes, dates and which app a file belongs to, never what's inside a file.
- It fetches nothing from the internet.

## Privacy

Caretaky runs on your Mac. This plugin and Caretaky's MCP server send no data anywhere; what Claude sees stays in your conversation with Claude. Busy Road's privacy policy: https://www.caretaky.com/privacy

## Licence

The files in this plugin are MIT licensed (see LICENSE). Caretaky itself is a paid app by Busy Road Creative Limited.
