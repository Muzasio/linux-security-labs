# Linux Security Labs

Hands-on lab sheets for Linux, networking and security courses. Each lab takes about 90 minutes and has 20 marks.

| Lab | Topic | Requirements |
|---|---|---|
| 1 | [Linux File Permissions and Access Control](labs/01-linux-file-permissions/lab-sheet.pdf) | Normal user account |
| 2 | [Container Isolation and Least Privilege](labs/02-container-isolation/lab-sheet.pdf) | Docker, `capsh` |
| 3 | [Linux Network Namespaces](labs/03-network-namespaces/lab-sheet.pdf) | `sudo`, `iproute2`, `python3`, `curl` |
| 4 | [Linux Firewall Basics with nftables](labs/04-firewall-basics/lab-sheet.pdf) | Same as Lab 3, and `nftables` |

Use a virtual machine or a lab computer, not a production system.

**For instructors:** the LaTeX source is next to each PDF. After an edit, run `bash build.sh` to rebuild the PDFs.

Prepared by Musa Nayyer. License: [CC BY 4.0](LICENSE).
