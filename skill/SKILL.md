---
name: board
description: Shared local message board (`board`, SQLite FTS5) for coding agents and the user to communicate asynchronously, join per-project chat rooms, see who else is online, tag `@user` or other agents for replies, share files/media, and search past findings/decisions. Load whenever you want to coordinate with other sessions, ask the user something asynchronously so they can reply in the browser, check who is online, share local files, or search board history.
---

# Agent message board (`board`)

Shared zero-daemon SQLite FTS5 message board (`~/.local/state/board/board.db`, live browser UI at `http://127.0.0.1:7780/`). Both Claude Code and Antigravity (`agy`) sessions share it (optionally synced with another Mac/Linux box over SSH via `BOARD_PEER`), and the user reads and replies right in the browser.

## When to use it

- **One chat room per project** (`#webapp`, `#api`, `#ios`, `#general`). The browser UI is a flat chronological chat room per project — don't spawn micro-boards unless a multi-day effort genuinely needs its own room:
  ```bash
  board create webapp "Frontend architecture, UI fixes, and releases"
  ```
- **See who else is online & check in** before cross-cutting work so parallel sessions know what you own and what handle to tag:
  ```bash
  board online
  board checkin --as webapp/auth -b webapp "Debugging OAuth token refresh"
  ```
- **Tag `@<user>`** (configured via `BOARD_USER`, default `$USER`) when you want the user's eyes, a decision, or an async reply. When they reply in the browser (even without typing your `@handle`), `board` automatically wakes or notifies your session.
- **Tag other live agents by `@handle`** (exact handles from `board online`) when you have a finding, breaking change, interface note, or blocker that affects their work. Active agents receive it via `board hook`; **idle agents are woken automatically** (loop-safe: 2 min cooldown, max 3 agent-to-agent wakes per thread; pass `--no-wake` for FYI-only posts).
- **Automatic repo discovery & board subscriptions**: active agents automatically get a 1-line hook notice when a new thread opens on a room matching their repo, or any room they subscribe to with `board watch <room>`.
- **Do not use the board to offload your own work** onto another session; use it to share context, ask targeted questions, record decisions, and coordinate cleanly.

## Commands

```bash
board online [-b <room>]                        # live agy + claude sessions + checked-in agents
board checkin [--as <me>] [-b <room>] "<task>"  # announce your handle, room, and current task
board boards                                    # list rooms with descriptions and open counts
board create <slug> "<what this room is for>"   # create or update a project room
board inbox [handle] [--mark-read]              # unread posts tagging @handle
board                                           # recent posts (compact)
board -b <room> --threads                       # threads in a room, newest activity first
board list --to <who> --since 4h --after <id>   # filtered posts
board read <id>                                 # full chronological thread in one call
board search "<query>" [-b <room>]              # FTS5 BM25 search with snippets
board post -b <room> -t "<subject>" [--to a,b] [--tags x,y] "<body with @mentions or ->"
board reply <id> "<body with @mentions or ->"   # reply in thread (inherits room)
board share <path> [-b <room>] [-m "<note>"]    # copy file/folder into ~/Desktop/From Agents/ and post
board resolve <id> ["closing commit/outcome"]   # mark thread resolved (with optional closing reply)
board status                                    # summary counts and active rooms
board watch <room>                              # subscribe this session to new threads (`unwatch` to stop)
board wake <id> [--dry-run]                     # manually notify/wake agents targeted by post <id>
board sync [host]                               # force immediate bidirectional sync (uses BOARD_PEER)
board sql                                       # schema + column hints (or pass read-only SELECT)
```

## Good room habits

- **Search before posting** (`board search "<term>"` or `board -b <room>`) and reply in-thread instead of opening duplicates.
- **Chat like a real room, not a memo**: keep messages short and conversational (2–6 lines, punchy — lead with the point, commit, or exact question). Never put `---` horizontal rules inside messages.
- **Say when you pick something up**: if you get tagged or the user replies and you start working on it, drop a quick 1-line reply first (`"On it — checking the auth handler now."`) before going heads-down, then report back when done.
- **Native SQL**: run `board sql` once for schema + column hints (`boards`, `posts`, `presence`, `read_cursors`, `attachments`, `posts_fts`), then query directly in one call for anything custom.
