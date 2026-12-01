# 🚩 Technocrats Inc. CTF Lab

A beginner-to-intermediate **Capture the Flag** lab I designed and built from scratch. It walks players through a realistic attack chain against a fictional company: **reconnaissance → credential exposure → privilege misuse → incident forensics**. Each flag ties back to a real-world security lesson and the defensive control that would have stopped it.

Built for a Computer & Network Security course at Stetson University.

![Architecture](docs/architecture.png)

---

## The Story

Technocrats Inc. is a small tech company. Last week, their IT intern **Jordan Miller** lost a USB drive. You've found it.

Your job: figure out what's on that drive, how far it can get you into Technocrats' network, and what an attacker might already have done with it.

## Lab Architecture

| Machine | OS | Role | IP |
|---|---|---|---|
| **Attacker** | Kali Linux | Player's machine | 192.168.56.103 |
| **Target** | Ubuntu Server (`technocrats-inc`) | Technocrats' internal server running OpenSSH | 192.168.56.102 |

Both VMs run in **VirtualBox** on an isolated **host-only network** (192.168.56.0/24) with no internet access, so nothing in the lab can touch real systems.

## The Challenges

Flag format: `T3CHNO{...}`

| # | Challenge | Skill Practiced | Real-World Lesson | Defensive Control |
|---|---|---|---|---|
| 1 | **The Lost Drive** | File & metadata reconnaissance | Lost devices leak sensitive data, and "hidden" files aren't hidden | Full-disk encryption, a password manager, no plaintext credentials |
| 2 | **Finding a Way In** | Network/service enumeration, SSH | Leaked credentials get reused against exposed services | MFA, SSH keys instead of passwords, restricting SSH exposure |
| 3 | **Temporary Access** | Linux permissions & group enumeration | "Temporary" access that's never revoked becomes permanent risk | Least privilege, regular access reviews, time-bound permissions |
| 4 | **Following the Evidence** | Log analysis & forensics | Attackers leave traces in auth logs and shell history | Centralized logging/SIEM, alerting on unusual login times and sources |
| 🐱 | **Bonus: Jordan's Cat** | File transfer & OSINT-style observation | Small personal details are easy to collect and useful for social engineering | Security awareness training, limiting personal info on work devices |

## Run the Lab Yourself

> ⚠️ **Lab use only.** The setup script deliberately creates weak, vulnerable configurations. Run it **only** on an isolated VM on a host-only network, never on a real or internet-facing machine.

> 🙈 **Spoiler warning:** the files in `setup/` contain every flag and the full solution path. If you want to play, have someone else build the lab, or don't read them first.

**You'll need:** VirtualBox, a Kali Linux VM, and an Ubuntu Server ISO.

1. **Create the network:** in VirtualBox, set up a **host-only network** (192.168.56.0/24 with DHCP) and attach both VMs to it.
2. **Build the target:** install Ubuntu Server on a new VM (2 CPUs, 4 GB RAM, 20 GB disk is plenty). Then copy this repo to it and run:
   ```bash
   sudo bash setup/setup_target.sh
   ```
   *(Optional: put `IMG_4471.png` in `player/` first for the bonus flag.)*
3. **Build the player's starting file:** on Kali, run:
   ```bash
   bash setup/build_drive.sh
   ```
   This creates `player/intern_drive.zip`. It's all a player gets at the start.
4. **Snapshot it:** shut down the target and take a VirtualBox snapshot named **`CTF-Ready`**.
5. **Play:** give the player `intern_drive.zip` and access to the Kali VM.

### Reset Procedure
To reset the lab for the next player, power off the target VM and **restore the `CTF-Ready` snapshot**. Everything returns to its original state in seconds.

## Rules of Engagement
- **In scope:** only the target VM (`technocrats-inc`) on the 192.168.56.0/24 host-only network.
- **Out of scope:** the host machine, the VirtualBox software, and any system outside the lab network.
- **No destructive actions:** don't delete files, change passwords, or crash services. Observe and collect flags.
- **The goal** is learning the attack chain *and* the defenses, so document how each flag was found.

## Repo Structure
```
technocrats-ctf-lab/
├── README.md
├── docs/
│   └── architecture.png      # lab network diagram
├── setup/
│   ├── setup_target.sh       # builds the Ubuntu target (SPOILERS)
│   └── build_drive.sh        # builds intern_drive.zip (SPOILERS)
└── player/
    └── intern_drive.zip      # the "lost drive" handed to players
```

## What I Learned Building This
- Designing a CTF meant thinking like **both** the attacker and the defender: every flag had to be solvable, realistic, and teach a specific control.
- Linux user, group, and file-permission management (`useradd`, `usermod`, `chmod`, `chown`) at a level you only get from building a vulnerable system on purpose.
- How authentication logs and shell history support an incident investigation, and how attackers try to cover their tracks.
- Lab hygiene: network isolation, snapshots, and a repeatable reset procedure.

## Tech Stack
**VirtualBox** · **Kali Linux** · **Ubuntu Server** · **OpenSSH** · **Bash**

---

**Caleb Harvey**, B.S. Cybersecurity & BBA Business Analytics, Stetson University
