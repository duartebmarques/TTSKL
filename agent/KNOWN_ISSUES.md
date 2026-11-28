# KNOWN_ISSUES — defects left unfixed. One line each: `- <symptom> | seen when: <build, input, environment> | workaround: <…> | status: open`
- TTSKL.ps1 has never been executed (syntax and behaviour unproven) | seen when: written 2026-11-27 on Linux without PowerShell | workaround: run the manual check in agent/TOOLS.md | status: open
- commit blocked: git has no user.name/user.email on this machine | seen when: 2026-11-27 first commit | workaround: user sets identity, then `git commit` (files are staged) | status: open
