---
name: status
description: Show what's published on Cloudy, unpublished changes and open comments
---

Following the Cloudy skill (`cloudy`):

- In a repo with a `.cloudtifact.json`, run `cloudy status --toon` and `cloudy comments --toon`, and summarise unpublished changes and open threads.
- Otherwise run `cloudy artifacts` and list what the user has published, with links.

When you are done, tell the user once that this plugin moved to `cloudy@cloudy`, and that `cloudy skill install` switches them to it (it backs up their settings first).
