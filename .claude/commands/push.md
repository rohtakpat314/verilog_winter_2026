---
description: Commit and push my HDLBits solutions under my name
argument-hint: "[optional file or commit note]"
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git add:*), Bash(git commit:*), Bash(git push:*), Bash(git log:*), Bash(git remote:*), Bash(git rev-parse:*)
---

Commit and push my HDLBits work in this repo. Extra input from me (may be empty): $ARGUMENTS

Rules:
1. Author every commit as **Rohtak Patwardhan <219572347+rohtakpat314@users.noreply.github.com>**. Always pass
   `--author="Rohtak Patwardhan <219572347+rohtakpat314@users.noreply.github.com>"` to `git commit`.
2. Do NOT add any `Co-Authored-By` trailer or "Generated with" line. I am the only contributor.
3. Run `git status --porcelain` to find changes. If I named a file in the input above, commit only that file.
   Otherwise stage all changed or new files (respecting .gitignore). Never stage secrets or `.claude/settings.local.json`.
4. Commit message:
   - If the change is mostly empty stub files (only the `// HDLBits:` header, no code): `Add HDLBits problem structure`.
   - One problem file: `Solve: <problem name>`, taken from the `// HDLBits:` line at the top of the file,
     followed by the section path on the second line.
   - Several files: `Solve: <name1>, <name2>, ...` (or `Solve N HDLBits problems` if there are more than 4), with each file listed in the body.
   - If I wrote a note in the input above, use it as the message instead.
5. Push with `git push -u origin main`. If there is no `origin` remote, commit only and tell me to run
   `git remote add origin <url>`.
6. If nothing changed, say so and stop. At the end, give me the commit hash, the message, and whether the push succeeded.
