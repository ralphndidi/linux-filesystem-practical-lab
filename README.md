# Linux Filesystem Practical Lab

> Hands-on Linux lab: explore the FHS, build a directory workspace, set permissions with `chmod`, and filter files with `find`, `grep`, `sort` and `wc`, with automated GitHub Actions validation.

![Validate Linux Lab](../../actions/workflows/validate-lab.yml/badge.svg)

## About

This repository supports the **Linux Filesystem Practical Exercise** (Linux Fundamentals, 60-90 minutes).
You play a junior Linux support technician who explores the Filesystem Hierarchy Standard (FHS),
organises training records in a home directory, applies file permissions, and filters text files.

| Item | Detail |
|------|--------|
| **Repository name** | `linux-filesystem-practical-lab` |
| **Course** | Linux Fundamentals |
| **Level** | Beginner |
| **Duration** | 60-90 minutes |
| **Skills** | FHS navigation, `mkdir`, `touch`, `nano`, `ls`, `chmod`, `find`, `grep`, `sort`, `wc`, pipes |
| **License** | MIT |

## Learning outcomes

- Navigate common FHS locations (`/home`, `/etc`, `/var`, `/tmp`, `/usr`) and describe their purpose
- Create directories, nested directories, regular files and empty files
- Inspect files with `ls`, `ls -l`, `ls -a`, `ls -R`
- Change and verify permissions with `chmod`
- Locate files and filter text with `find`, `grep`, `sort`, `wc` and pipes

## Repository structure

```
linux-filesystem-practical-lab/
├── .github/
│   ├── workflows/validate-lab.yml    # CI: lint, simulate the lab, verify, check evidence
│   └── PULL_REQUEST_TEMPLATE.md
├── docs/
│   └── lab-guide.md                  # Condensed command cheat-sheet for Tasks A-G
├── notes/
│   └── answers.md                    # Your written answers (edit this)
├── screenshots/                      # Put your screenshots here (see naming below)
│   └── README.md
├── scripts/
│   ├── demo_setup.sh                 # Builds a sample workspace (used by CI / for testing)
│   └── verify_workspace.sh           # Checks YOUR ~/linux_practical workspace
├── .gitignore
├── LICENSE
└── README.md
```

## How to use

1. **Do the lab** in your own Linux account (not root). Work only inside your home directory.
2. **Check your work** locally:
   ```bash
   bash scripts/verify_workspace.sh            # checks ~/linux_practical
   bash scripts/verify_workspace.sh /some/path # or a custom path
   ```
3. **Save screenshots** into `screenshots/` using the names in `screenshots/README.md`.
4. **Write your answers** in `notes/answers.md`.
5. **Commit and push**:
   ```bash
   git add .
   git commit -m "Complete Linux filesystem practical"
   git push origin main
   ```
6. Open the **Actions** tab on GitHub and confirm the *Validate Linux Lab* workflow is green.

> Leave `~/linux_practical` in place on your machine for instructor review. Do not delete your work.

## What the GitHub workflow does

| Job | Purpose |
|-----|---------|
| `lint-scripts` | Runs ShellCheck on all scripts in `scripts/` |
| `simulate-lab` | Builds a sample workspace, runs the verifier (must pass), then breaks it and confirms the verifier fails |
| `check-submission` | Confirms required files exist and warns about missing screenshots or unanswered questions |

## Safety

- Never run the exercise as `root`.
- Do not edit or delete anything in `/etc`, `/usr`, `/var`, `/boot` or other system locations.
- If you see `Permission denied`, record it and continue. Do not try to bypass it.

## License

Released under the [MIT License](LICENSE).
