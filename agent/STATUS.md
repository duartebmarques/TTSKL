# STATUS — read at every session start; at most 30 lines; update whenever a line changes
Goal: the shortest, most readable Windows script that logs key presses to a file on the Desktop, to troubleshoot ghost key presses; no dependencies, no persistence, single file a non-technical user can run and anyone can audit.
State (2026-11-27): TTSKL.ps1 written (PowerShell, polls GetAsyncKeyState, logs to Desktop\TTSKL-keys.log) with README.md. NOT yet run on Windows: this machine is Linux with no PowerShell. An earlier Linux /dev/input version was dropped when the user said the target is Windows.
Machine changes (outside this folder, each with how to undo it): GitHub repo duartebmarques/TTSKL created, public (undo: `gh repo delete duartebmarques/TTSKL`); git identity set for this repo only.
Pending restore: none.
In flight (started, not finished; with its task file): none.
Next: review findings (2026-11-28: QuickEdit pause, startup stale presses, poll-rate claim, AV block, invisible errors) await go-ahead; run TTSKL.ps1 on a real Windows 10/11 machine (manual check in agent/TOOLS.md); fix whatever it shows; note whether Defender flags it.
