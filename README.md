# TTSKL - Transparent Troubleshooting Keylogger (Windows)

Is your computer doing random things by itself? This shows whether it is receiving
"ghost" key presses or mouse clicks that nobody made.

The whole program is one short, commented file: [TTSKL.ps1](TTSKL.ps1). Open it in
Notepad and read it - that is the point.

## Use
1. Right-click `TTSKL.ps1` -> **Run with PowerShell**. A window opens and lists every key press.
2. Use the computer normally, or leave it alone and watch for keys you did not press.
3. Close the window to stop.
4. Read `TTSKL-keys.log` on your Desktop, then **delete it** - it contains everything
   you typed while the window was open, passwords included.

A log line looks like: `2026-11-27 19:30:02.114  PRESSED  A (code 65)`.
Mouse buttons appear as `LButton`, `RButton`, `MButton`.

## What it does not do
- No network, no hiding, no installing, no administrator rights.
- No autostart: it runs only while its window is open and is gone after closing it or shutting down.

## Limits
- Antivirus may warn about it, because it does what a keylogger does. It is not disguised
  in any way; read the file and decide for yourself.
- It checks the keys about 60 times a second, so times are accurate to roughly 1/60 s.
- Keys typed into administrator windows, the login screen or "Do you want to allow..."
  prompts may not be seen.
- It cannot tell which keyboard a key came from.
