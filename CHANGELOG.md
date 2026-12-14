# Changelog
All notable changes. Versions are listed newest first. (Pre-1.0 entries are the early iterations;
add exact dates when you tag releases.) The in-app label shows the current version (v2.6.1).

## [2.8.0] - 2026-12-13
### Added
- `Cerberus-Files/` folder on the drive for everything Cerberus creates. `/folder` shows it.
- `/export FORMAT [last] [NAME]` writes the conversation (or the last reply) as PDF, XML, TXT, Markdown, HTML or JSON. `/saveas NAME[.ext]` saves the last reply, or one of its code blocks, under any file name and type (`.pdf` and `.xml` are built properly). Files are never overwritten.
- PDF writer built into Cerberus (no extra software): paginated, with page numbers.
- Speed sensing: `/speed` (this computer's RAM, CPU and GPU, and which models fit), `/speed test` (measures real tokens per second per installed model, saved in `data/speed.json` for that computer), `/speed use` (switch to the recommended model). Original menu `k`, full-screen menu 16. A one-line hint about the computer appears on the full-screen welcome screen.
- `/edit`: the AI proposes edits to its own files (persona, models, settings, browser page, readme, or any text file in the Cerberus folder, including `src/`), shows the change, and applies it only on `/edit apply`. Backups in `Cerberus-Files/backups`, `/edit undo` reverts, JSON and Go files are syntax-checked first. Engine, models and program folders cannot be edited.
- `data/persona.txt`: standing instructions added to every model's prompt (edit it with `/edit persona ...`).
- Original menu: `k` speed test, `e` guided AI edit, `o` show the Cerberus-Files folder. Full-screen menu: 16 Speed test, 17 Files folder (Quit is still number 12).
- `rebuild-unix.sh` and `rebuild-windows.bat` rebuild the programs from `src/` (needs Go; the library is vendored so no internet is needed).
### Changed
- Chats saved with `/save`, `t`, or menu 15 now go to `Cerberus-Files/chats` (was `data/chats`).
- Full-screen view: Up/Down arrows, PgUp/PgDn (a page at a time), Home/End scroll the chat from any focus; the mouse wheel scrolls in most terminals; a note shows when you are scrolled up. The head picture is hidden once you start chatting so the conversation gets the room. Your conversation stays on screen when you switch views.
### Fixed
- Switching to the full-screen view with `z` could leave the first keys stuck until Esc + Enter (a keyboard read left waiting in line mode). Keys are now read only on demand, the console input buffer is flushed on entry, and the view always starts on the chat screen.
### Removed
- The older block-character head art and its `--blockart` option (the flag is still accepted and ignored).

## [2.7.0] - 2026-12-10
- **<ins> Save A Conversation</ins>**  
/save in chat, "t" in the original menu, menu 15 in the full-screen view, or
                         "Save as text" in the browser GUI. Files go to data\chats\ on the drive.
   
- **<ins>Switch the view:</ins>**      
"z" in the original menu, /interface in chat, or Settings (menu 10) item 4 in the
                         full-screen view. It switches live and remembers your choice (data\settings.json).
                         --full / --classic still force one view for a single run.
**note:** Switching to the full-screen view is buggy, i am working on a fix
- **<ins>Help Menu:</ins>**               
 lists every slash command and what it does.
- **<ins>Finer head artwork:<ins>**
the head now uses Braille dot characters (4 times the pixels). If your console font
                         lacks them you will see boxes or question marks: use Windows Terminal, or start with
                         --blockart (add it to the end of the line in launch-windows.bat) for the older art.

## [2.6.1] - 2026-11-22
### Added
- Eject-on-quit: modified to work better on windows.

## [2.6.0] - 2026-11-18
### Added
- Add a model from inside Cerberus: paste an Ollama tag (including `username/model`), watch the download progress, and the entry is written to `data/models.json`.
- Replace a model: the new one downloads first and the old one is removed only if that succeeds.
- Delete a model, with its files removed unless another entry shares the same model.
- The Model page marks each model installed or not installed; `d` downloads the missing ones.
- `/reload` (and `x` in the original menu) re-reads `data/models.json` without restarting.
- Browser GUI: a "Manage models" panel with the same actions (background and styling unchanged).
- Menu items 13 (Add model) and 14 (Replace/Delete model) in the numbered menu, shown above Quit; numbers 1-12 are unchanged. Original menu: `a`, `r`, `x`.

## [2.5.0] - 2026-11-16
### Added
- `data/models.json`: edit model names, descriptions, Ollama tags and prompts without rebuilding. Created on first run; falls back to the built-in five if damaged; up to 9 models.
- `--pull` (and `--prune`): download every listed model; the install scripts now call it.
- The browser GUI reads the same model list (background and styling unchanged).
### Changed
- "Use indexed files" is ON by default in the terminal and the browser GUI.
### Removed
- Eject-on-quit (it was unreliable). Eject the drive from the system as usual.

## [2.4.0] - 2026-11-16
### Added
- "Changing models" walkthrough (remove a model, add another, put it in an existing slot) in the README files.
### Changed
- The in-app version label reads v2.4. (Every change from now on bumps the version.)

## [2.3.0] - 2026-11-15
### Added
- A big CERBERUS title and the version are drawn above the original menu.

## [2.2.0] - 2026-11-15
### Changed
- The original lettered menu is the default again, with the Cerberus head (black and white) beside it. The head is sized to the window: large, medium, or hidden.
- The full-screen interface is still available with `--full` (its label now reads v2.2).
### Added
- `/model` in the original menu's chat (list, `/model N`, `/model name`); `/mode` still works.
- Quitting from the original menu offers to eject/unmount the drive (removable drives only).

## [2.1.0] - 2026-11-14
### Added
- The old menu options return as numbered items: Index selected, Use files (on/off), Load index, Save index, Delete index, Clear index.
- `/model` in chat to list models; `/model N` or `/model name` to switch.
- "Indexing done" message when indexing finishes; the sidebar shows `(indexing)` while it runs.
### Changed
- The Cerberus head only shows on the Chat page, giving other pages the full window.
- Shorter menu labels so they fit the sidebar.
### Fixed
- Indexing commands were hidden inside the Files page and cut off in short windows.

## [2.0.0]
### Changed
- Number-plus-Enter controls: the input box is a command line on every screen (arrow keys still work as a backup).
- "Tiers" renamed **Model** and moved under Chat; the ready/not-ready line is now **Status**.
- Menu items are numbered; version label updated.

## [1.0.0]
### Added
- Full-screen terminal UI in the dashed-border style: sidebar menu, Cerberus head (converted from a reference picture, white with orange eyes), chat bubbles, input box.
- Layout adapts to any window size: big/medium head, no head when tight, top menu bar in narrow windows, classic menu below 40x12.
- Quit asks whether to eject/unmount the drive (removable drives only).
- Windows launcher runs the helper from a temporary copy so the drive is not locked; the engine's whole process tree is stopped on exit.
- Stats: real drive usage, indexed file count, model status.
### Changed
- The browser GUI is a hand-edited `index.html` (photo background, muted dark/orange theme), shipped unchanged.

## [0.6.0]
### Added
- Jarvis-style personality: direct, no titles or roleplay actions, honest that it is offline.
- Default prompt answers directly (no lecturing); a narrow set of requests is still declined.
- "Files consulted" toggle (`/sources`, checkbox in the web GUI).
- Saved-index location is shown after saving.
- Personality text hidden behind a button in the web GUI.

## [0.5.0]
### Added
- Document indexing: PDF, DOCX, XLSX, PPTX, ODT/ODS/ODP, RTF and HTML (pure Go, read-only).

## [0.4.0]
### Added
- Terminal menu is the default; `--web` opens the browser GUI.
### Fixed
- Models load into RAM instead of being memory-mapped (fixes read errors on some USB drives).
- Models stay loaded for 30 minutes and preload when chat starts (fixes the slow first message).

## [0.3.0]
### Added
- Optional encrypted saved index stored on the host computer (passphrase required, never loaded automatically, refreshed on load).

## [0.2.0]
### Added
- Go helper (one binary per OS): serves the UI, proxies the engine, and provides read-only file browsing, indexing and keyword search.
- Local-only web server with a per-session token and host check.
- Security mode (defensive / authorized-testing prompt on the 7B model).

## [0.1.0]
### Added
- First portable kit: Ollama engine on the drive, four models (Speed, Standard, Coding, Power), browser chat, launchers for Windows/macOS/Linux, and model installer scripts.
