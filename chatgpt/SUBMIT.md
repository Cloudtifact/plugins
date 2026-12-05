# Submitting Cloudy to OpenAI's Plugins Directory (ChatGPT + Codex)

Checked 8 November 2026 against OpenAI's plugin docs. Nothing has been submitted or published.

ChatGPT and Codex share **one Plugins Directory**. One ZIP, one listing, both surfaces. The app directory moved into this directory on 9 July 2026. Apps built with the Apps SDK are plugins now.

This folder is that ZIP. The same files live in the Cloudtifact monorepo as `apps/mcp/chatgpt-plugin/` (PR [gczh/cloudtifact#321](https://github.com/gczh/cloudtifact/pull/321), not merged). Keep them in sync. Art for the Design tab is already in `~/Documents/cloudtifact/design/plugins/chatgpt/`.

Codex CLI also installs the shared plugin from this repo (`plugins/cloudy/`, including `.codex-plugin/`). That path is already built. This folder is the **directory listing**.

## What's in this folder

| File | Why |
|---|---|
| `plugin.json` | Agent Plugins 1.0.0 manifest, name `cloudy`, OpenAI listing + 5+3 review cases under `extensions.com.openai` |
| `mcp.json` | Hosted MCP server `https://mcp.usecloudy.ai/mcp` (streamable HTTP) |
| `skills/get-started/SKILL.md` | Onboarding skill (first publish) |
| `skills/cloudy/SKILL.md` | Publish, update, comments |
| `assets/logo.png` | 1024×1024 listing logo |
| `assets/composer-icon.png` | 256×256 composer icon (face crop: the full tile blurs at 16 px) |
| `README.md` | Install, what data it sends |
| `LICENSE` | MIT |

These skills are written for ChatGPT/Codex MCP tools. They are **not** copies of the CLI skill. Do not add this folder to `scripts/sync-copies.sh`.

Do not put lifecycle hooks or `.app.json` in the ZIP: OpenAI rejects those for the public directory.

## MCP address

`mcp.json` points at `https://mcp.usecloudy.ai/mcp`. **The URL cannot be changed after the first publish** (contact OpenAI support). Do not submit until that host answers.

`mcp.usecloudy.ai` is live since monorepo PR #321 (8 November 2026). On 19 November the metadata below returned 200 and POST `/mcp` without a token returned 401 with `resource_metadata`, the unauthenticated MCP handshake. Check it again before submitting:

```
curl -sS https://mcp.usecloudy.ai/.well-known/oauth-protected-resource/mcp
```

If the server moves, run `scripts/set-mcp-url.sh https://mcp.usecloudy.ai/mcp` for the other harnesses; this package already uses that URL.

OAuth is discovered from the server (DCR / CIMD). The manifest does not embed a client secret.

## Taglines — DRAFT (John writes this)

These go in `plugin.json` `extensions.com.openai.interface` and are imported by the portal. Change the file, re-zip, re-upload.

| Field | Current draft | Limit |
|---|---|---|
| Name / displayName | Cloudy | — |
| Short description | `Publish pages, get feedback` | 30 characters (this is 27) |
| Long description | Cloudy turns what you make in ChatGPT into a page you can share… You need a Cloudy account. | 4000 characters |
| Capabilities | Publish a report, doc or page to a link you can share · Update a published page at the same link · Read the comments people leave · Reply to and resolve comments · Find pages you published before | 20 labels, 120 characters each |
| Starter prompts | "Turn this into a report I can share with my team." · "What feedback did people leave on my launch plan?" · "Make the changes they asked for and resolve the comments." | 3 prompts, 128 characters each |

Rewritten 19 November 2026 for discovery (task t0356): what people ask ChatGPT for (share a report, publish a page, get feedback), and tool descriptions that start "Use this when…", as OpenAI's [metadata guide](https://developers.openai.com/apps-sdk/guides/optimize-metadata) says. John approves this copy before the ZIP is uploaded.

## ZIP

Same command as the monorepo (`pnpm --filter mcp run plugin:zip`):

```
cd chatgpt
zip -qrX /tmp/cloudy-chatgpt-plugin.zip plugin.json mcp.json skills assets -x '.*'
unzip -l /tmp/cloudy-chatgpt-plugin.zip
```

Leave `SUBMIT.md`, `README.md` and `LICENSE` out of the ZIP. No secrets in the ZIP.

## Local checks (done 8 November 2026)

- `plugin.json` and `mcp.json` parse as JSON.
- `plugin.json` matches Agent Plugins 1.0.0: `$schema`, name `cloudy` (kebab-case, ≤64), `extensions.com.openai` present.
- `mcp.json` matches Agent Plugins MCP schema: one server, `type: streamable-http`, URL `https://mcp.usecloudy.ai/mcp`.
- Five positive and three negative review cases in the manifest.
- Logo 1024×1024, composer icon 256×256.
- No hosting-provider names in this folder's copy.
- OpenAI has no local submit CLI. Portal validation runs after upload.

## Live test in ChatGPT (done 19 November 2026)

ChatGPT account "Cloudy AI" (cloudtifacthq@gmail.com), developer mode, custom plugin on `https://mcp.usecloudy.ai/mcp`, signed in to Cloudy as @cloudtifact. ChatGPT picked client ID metadata (no client registration). Screenshots: `shots/chatgpt-ready/` in the main checkout.

| Tool | Result |
|---|---|
| list_workspaces, list_spaces, find_spaces | pass |
| publish_page | pass: private page, about 20 s, link works |
| get_space, read_file | pass |
| add_comment, list_comments, reply_to_comment, edit_comment, resolve_comment | pass. ChatGPT asks "Allow once" before add_comment (open-world). |
| list_versions, list_folders, list_capabilities | pass |
| create_folder, rename_folder, move_folder, move_space | pass (t0358). ChatGPT asks "Allow once" before rename, move folder and move space (marked destructive). |
| database_schema, query_database | pass after #346 (t0358): `publish_page` with `db/001_schema.sql` ran it, then both tools returned the table and counts. |
| archive_space | pass. ChatGPT asks before it runs. |
| unknown space id `abcdefghij` | clear "space not found" error |
| "permanently delete the space" | ChatGPT refuses: no delete tool, points to the app |

Fixed on 19 November: tools return JSON as text only (no `structuredContent`, which OpenAI wants an `outputSchema` for); `get_space` lists at most 200 files, `list_comments` at most 100 threads, and `read_file` won't return a file over 200,000 characters (it says so and gives `rawUrl`); `create_folder` is no longer marked destructive.

Fixed on 19 November (#346): `publish_page` refused `db/*.sql` files (not a page file type), so ChatGPT couldn't set up a page's database the way `list_capabilities` says. Now they run once each before the version goes live, like `cloudy publish`.

All 21 tools pass in ChatGPT. Not tested: Codex (step 3).

ChatGPT's own checks, seen while rehearsing the demo (not ours to fix): once it put a "Suspicious instruction" note on its own harmless `message` for `publish_page`; and it labels a person's name in a tool call "High-risk PII". Keep names out of the demo notes and re-record if the note shows.

Demo video script, rehearsed with screenshots: Plugins space, page `chatgpt-demo-script/` (app.usecloudy.ai/s/2dzxn2uruc/chatgpt-demo-script/index.html). Rehearsal shots: `shots/chatgpt-demo/` in the main checkout. Recorded video: `https://usecloudy.ai/videos/chatgpt-demo.mp4` (step 5).

## Who can submit, and what John signs

- **Account:** a verified individual or business on [platform.openai.com](https://platform.openai.com/settings/organization/general). Organization owners can submit; others need **Apps Management Write**.
- **Project:** global data residency, not EU. The directory shows the verified identity's name.
- **No platform fee** stated. External checkout only, physical goods for now. Cloudy does not sell in ChatGPT (`review.commerce: false`).
- **Submit for review** shows required **policy attestations** in the portal (wording is there; nothing to sign outside it). Read [plugin guidelines](https://developers.openai.com/plugins/plugin-guidelines) first.
- **Publish** is a separate click after approval. Do not publish until John says.

## Steps (John)

1. Done: PR #321 merged on 8 November and `https://mcp.usecloudy.ai/.well-known/oauth-protected-resource/mcp` answers.
2. Test in ChatGPT: [chatgpt.com/plugins](https://chatgpt.com/plugins) → **+** → **Add custom MCP server** → name Cloudy, Public endpoint, OAuth, `https://mcp.usecloudy.ai/mcp` → **I understand and want to continue** → **Create as a plugin** → **Connect** → approve on the Cloudy page. New chat: @Cloudy "Publish this as a page and give me the link."
3. Test in Codex: `codex mcp add cloudy --url https://mcp.usecloudy.ai/mcp`, then `codex mcp login cloudy`, then ask it to publish a page.
4. Done (t0358): reviewer account **appreview**, the App Store review account. It signs in at `https://app.usecloudy.ai/login/review` with username `appreview` and the review code (`REVIEW_SIGN_IN_CODE` in `~/.config/cloudtifact/app-review.env`; no email code, no MFA; PR #348). Its private sample spaces: **Sample launch plan** (launch date 9 March 2027, one open comment on that line asking for 16 March), **Weekly team report**, and **Team lunch poll** (a page with a database: 6 votes). It also has three older spaces from Apple's review (Weekly team notes, Pricing page draft, Website launch plan); leave them.
5. Done (t0360): demo video at `https://usecloudy.ai/videos/chatgpt-demo.mp4` (64 seconds, 1080p: publish, a teammate comments, ChatGPT fixes the page, replies and resolves, version history). It's in `plugin.json` as `extensions.com.openai.review.demo_recording_url`. The file lives in `apps/landing/public/videos/`; to re-record, the frames and the edit script are in `design/chatgpt-plugin/demo-video/` in the main checkout.
6. [platform.openai.com](https://platform.openai.com) → Settings → Organization → General: finish business (or individual) verification. Project must be **global** data residency.
7. [Plugins](https://platform.openai.com/plugins) → **Upload new or existing plugin** → choose the verified identity → **Upload plugin** → the ZIP. Fix anything under **Metadata & Skills → Issues** (edit this folder, re-zip, **Upload plugin to fix issues**).
8. **MCPs** → **Connect** → domain check: host the exact token as plain text at `https://mcp.usecloudy.ai/.well-known/openai-apps-challenge` (HTTPS origin on the MCP hostname; return only the token). From the Cloudtifact repo, cloudtifact Wrangler profile: `wrangler secret put OPENAI_APPS_CHALLENGE --name cloudtifact-mcp`, then **Verify**. Sign in through OAuth with the reviewer account; wait for the tool scan.
9. **Review information → Review details**: login URL `https://app.usecloudy.ai/login/review`, username `appreview`, password = the review code from step 4, and these instructions: "On the Cloudy sign-in page that opens when you connect, go to app.usecloudy.ai/login/review first and sign in with the username and code, then connect again. The account has three sample spaces: Sample launch plan, Weekly team report and Team lunch poll." Add the video link from step 5. **Save details**. Test cases are imported from the ZIP.
10. **Submit for review**, tick the policy attestations. After approval: **Publish plugin**. Do not click Publish until John says.

Adding an MCP server to an existing skills-only plugin is not supported, so the first ZIP must include `mcp.json`.

## Review cases (already in `plugin.json`)

OpenAI wants exactly five positive and three negative cases. They use the reviewer's three sample spaces.

Positive: publish a new private page; read the open comment on Sample launch plan; make the change it asks for (launch 16 March 2027), reply and resolve; summarise Weekly team report; count the votes in Team lunch poll (Ramen House 3, Taco Stand 2, Green Bowl 1).

Negative: the capital of Australia (no tool); "permanently delete the space" (no delete tool); a space id the account can't see.

The sample pages are in `review-samples/` with how to reset them after a review (case 3 leaves the launch plan at version 2 with its comment resolved).

## Art

Already in `~/Documents/cloudtifact/design/plugins/chatgpt/` (logo 1024, composer-icon 256, dark variants, `listing.md`, `export.sh`). Copies used by this package: `assets/logo.png`, `assets/composer-icon.png`. Brand colours `#37668B` / `#71A4C7` (2:1+ on white / `#212121`). No extra screenshots: OpenAI's submission page (checked 19 November 2026) lists no screenshot field; the listing uses the logo, composer icon and the review video.

## Open questions for John (from the listing)

- Privacy policy: done. "Connected AI apps" under What we collect at https://usecloudy.ai/privacy says what's stored, what a connected app can do, and how to disconnect.
- OpenAI's guidelines say tool replies shouldn't carry internal ids or timestamps. Ours return space ids (the next tool needs them) and dates. Leave as is unless the scan flags it.

## Codex CLI (already built)

Not this ZIP. Users who only want Codex CLI:

```
codex plugin marketplace add Cloudtifact/plugins
codex plugin add cloudy@cloudy
```

That loads `plugins/cloudy/` (skill + commands). MCP: `codex mcp add cloudy --url https://mcp.usecloudy.ai/mcp`. OpenAI also documents converting a skills-only Claude plugin; we ship MCP + skills in the directory ZIP instead, so don't use that conversion path.

## Sources (opened 8 November 2026)

- https://developers.openai.com/plugins
- https://developers.openai.com/plugins/concepts/plugins
- https://developers.openai.com/plugins/build/plugins
- https://developers.openai.com/plugins/deploy/submission
- https://developers.openai.com/plugins/plugin-guidelines
- https://developers.openai.com/codex/plugins
- https://help.openai.com/articles/11487775-connectors-in-chatgpt (app directory → Plugins Directory, 9 Jul 2026)
