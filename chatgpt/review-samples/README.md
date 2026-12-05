# Review sample spaces

What OpenAI's reviewer finds in the `appreview` account (private spaces, sample data). The review cases in `apps/mcp/chatgpt-plugin/plugin.json` use them.

| Folder | Space | What's in it |
|---|---|---|
| `sample-launch-plan/` | Sample launch plan (`arz5tbd493`) | A launch plan, launch date 9 March 2027. One open comment on that line: "Can we move launch to Tuesday 16 March 2027? …" |
| `weekly-team-report/` | Weekly team report (`jvlmrqt5jv`) | A weekly update with numbers, highlights, problems and next steps. |
| `team-lunch-poll/` | Team lunch poll (`h90cme334w`) | A page with a database (`db/001_schema.sql`, 6 votes): Ramen House 3, Taco Stand 2, Green Bowl 1. |

## Reset after a review

A reviewer who runs every case leaves the launch plan at version 2 with its comment resolved, and may vote in the poll. As the appreview account (token from `POST /v1/auth/review-sign-in`, put in `CLOUDTIFACT_TOKEN`):

```sh
cloudy publish sample-launch-plan/index.html --space arz5tbd493
cloudy comment --space arz5tbd493 --quote "Launch date: Tuesday 9 March 2027." "Can we move launch to Tuesday 16 March 2027? Beta feedback lands late and QA wants one more week."
cloudy db query --space h90cme334w --write "DELETE FROM votes WHERE id > 6"
```
