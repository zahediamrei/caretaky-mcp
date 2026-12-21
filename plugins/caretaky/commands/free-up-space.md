---
description: Free up space on this Mac with Caretaky, safely
argument-hint: "[how much, e.g. 50 GB]"
---

Free up space on this Mac using Caretaky's tools. Target: $ARGUMENTS (if empty, as much as is safe).

1. Call `status` to see free space and what Caretaky can clear now.
2. Call `scan` for the places Caretaky knows (junk, leftovers, uninstaller) and read the results.
3. Clear the Safe finds. Before clearing any "Your call" finds, show me what they are and how big, and wait for my yes.
4. If that isn't enough, use `find` to look for large or old items (old videos, old projects, forgotten downloads) and `suggest` them with a short reason each. Tell me they're waiting in Caretaky's review list; move them only when I say so (`move_suggestions`).
5. Finish with what was freed and how to undo it (`history`, `restore`).
