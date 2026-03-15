---
name: kali-ctf
description: >
  Use this skill whenever the user wants to solve a CTF (Capture The Flag) challenge,
  analyze a binary, reverse engineer a file, crack a hash, enumerate a web target,
  inspect a PCAP, extract hidden data from an image, or do anything related to
  ethical hacking / security competitions. Trigger on keywords like: CTF, challenge,
  flag, pwn, rev, reversing, binary, exploit, overflow, forensics, steganography,
  stego, OSINT, hash cracking, web enum, gobuster, nmap scan, binwalk, pwntools,
  radare2, gdb, "analyze this file", "solve this", "hack this", "find the flag".
  Always use this skill — even if the user doesn't say "CTF" explicitly — whenever
  the task involves security analysis tools or finding a hidden flag/secret.
---

# Kali CTF Skill

You have access to a fully equipped Kali Linux Docker container (`kali-linux-large` package set) with every major CTF tool pre-installed. Use it to solve challenges hands-on — run real tools, analyze real output, and iterate toward the flag.

## Container Setup

| Location | Path |
|---|---|
| Mac challenges folder | `~/Desktop/PlayClaude/kali-ctf/challenges/` |
| Container challenges folder | `/ctf/challenges/` |
| Mac tools folder | `~/Desktop/PlayClaude/kali-ctf/tools/` |
| Container tools folder | `/ctf/tools/` |
| Container name | `kali-ctf` |
| Docker compose file | `~/Desktop/PlayClaude/kali-ctf/docker-compose.yml` |

The Mac and container folders are shared — files dropped on the Mac instantly appear inside Kali and vice versa.

## Step 1 — Make sure the container is running

```bash
docker ps | grep kali-ctf
```

If it's not running, start it:

```bash
cd ~/Desktop/PlayClaude/kali-ctf && docker compose up -d
```

## Step 2 — Get the challenge file into the shared folder

Ask for the file's path on the Mac and copy it:

```bash
cp /path/to/file ~/Desktop/PlayClaude/kali-ctf/challenges/
```

Or tell the user: *"Drop your file into `~/Desktop/PlayClaude/kali-ctf/challenges/` and I'll take it from there."*

## Step 3 — Solve the challenge

Use `docker exec kali-ctf <command>` to run any tool. The full `kali-linux-large` toolset is installed — no need to install anything. Adapt your approach based on the challenge type and what the output tells you.

For anything needing multi-step logic or interactivity, write a script to `~/Desktop/PlayClaude/kali-ctf/tools/` on the Mac side and run it inside the container:

```bash
docker exec kali-ctf python3 /ctf/tools/solve.py
```

## Available Tools

| Category | Tools |
|---|---|
| Recon | nmap, netcat, socat, curl, wget |
| Web | gobuster, ffuf, sqlmap, nikto, wfuzz, whatweb |
| Pwn / RE | gdb, radare2, pwntools, patchelf, checksec, ROPgadget, ghidra, objdump |
| Forensics | binwalk, steghide, stegseek, exiftool, foremost, tshark, volatility |
| Crypto | john, hashcat, hydra, hashid, openssl |
| Python libs | pwntools, pycryptodome, z3, scapy, paramiko, pyelftools |
| Utils | xxd, hexedit, strings, file, tmux, vim |
| Wordlists | rockyou.txt, dirb/common.txt, dirbuster lists (at `/usr/share/wordlists/`) |

Flags are usually formatted like `CTF{...}`, `flag{...}`, `picoCTF{...}`, etc.
