# Linux Security Labs

**Short, hands-on lab sheets for teaching Linux and container security.**

![Status: testing](https://img.shields.io/badge/status-testing-orange)
![Platform: Linux](https://img.shields.io/badge/platform-Linux-lightgrey)
![Labs: 2](https://img.shields.io/badge/labs-2-blue)
![Format: PDF and LaTeX](https://img.shields.io/badge/format-PDF%20%2B%20LaTeX-informational)
![License: CC BY 4.0](https://img.shields.io/badge/license-CC%20BY%204.0-green)

![Pages from the two lab sheets](docs/images/lab-sheets.png)

## What is Linux Security Labs?

Students remember security better when they see it on their own screen. Each sheet has learning outcomes,
a worked example, guided tasks and a marking rubric, so an instructor can print it and use it in one lab session.

| Lab | Topic | Time | Marks | Sheet |
|---|---|---|---|---|
| 1 | Linux File Permissions and Access Control | 90 min | 20 | [PDF](labs/01-linux-file-permissions/lab-sheet.pdf) · [LaTeX](labs/01-linux-file-permissions/lab-sheet.tex) |
| 2 | Container Isolation and Least Privilege | 90 min | 20 | [PDF](labs/02-container-isolation/lab-sheet.pdf) · [LaTeX](labs/02-container-isolation/lab-sheet.tex) |

## Features

- **Ready to print:** student details, result tables, answer lines and a marks table.
- **Full lab structure:** pre-lab, worked example, six tasks with a challenge, post-lab and rubric.
- **Safe to run:** no exploits and no attacks on other machines.
- **Easy to edit:** all sheets share one LaTeX style file, and one script builds the PDFs.

## How it works

```mermaid
flowchart LR
    A[Pre-lab reading] --> B[Worked example] --> C[Guided tasks] --> D[Challenge] --> E[Post-lab] --> F[Marking with the rubric]
```

## Quick start

**Use a sheet:** open a PDF from the table above and print it.

| Lab | Needs |
|---|---|
| 1 | Any Linux PC or virtual machine, a normal user account |
| 2 | Linux with Docker, the `alpine` image, `capsh` |

**Edit a sheet and build the PDFs** (needs `pdflatex`):

```bash
# Debian / Ubuntu
sudo apt install git texlive-latex-extra texlive-fonts-recommended lmodern
# Arch
sudo pacman -S git texlive-latexextra texlive-fontsrecommended
```

```bash
git clone https://github.com/Muzasio/linux-security-labs.git
cd linux-security-labs
bash build.sh
```

**Remove it:** delete the `linux-security-labs` folder.

## Known limits

- Times are estimates.
- Lab 2 expects a default Docker install. Rootless Docker, user namespace remapping and Docker Desktop give different answers.
- The CLO box is empty, because each university uses its own codes.
- Instructor answer keys are not in this repository.

## Troubleshooting

| Problem | Fix |
|---|---|
| Lab 1: `cat` still works after `chmod 000` | You are root. Use a normal user account. |
| Lab 2: permission denied on the Docker socket | Your user may not use Docker. Ask the lab administrator. |
| Lab 2: `capsh: command not found` | Install `libcap2-bin` (Debian, Ubuntu) or `libcap` (Arch). |

## Status

- **Tested:** Lab 1 commands on Debian 12 as a normal user. Lab 2 commands on Arch-based Linux with Docker 29.
- **Not tested yet:** other distributions, and use in a real class.

## License

[CC BY 4.0](LICENSE). You may use and change these sheets if you give credit.
