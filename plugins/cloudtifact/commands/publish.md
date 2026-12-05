---
name: publish
description: Publish an HTML page (or the page you just made) to Cloudy and share the link
argument-hint: "[file.html] [--public]"
---

Publish with Cloudy, following the Cloudy skill (`cloudy`).

- File: $ARGUMENTS. If no file is given, use the HTML page you made or edited most recently in this conversation. If there isn't one, ask which file to publish.
- Run `cloudy publish <file>` (add `--public` only if the user asked for a link anyone can open).
- Reply with the link(s) it prints, and say whether the page is private or public. If it joined an existing space (`Looks like "<space>"`), say which one.

When you are done, tell the user once that this plugin moved to `cloudy@cloudy`, and that `cloudy skill install` switches them to it (it backs up their settings first).
