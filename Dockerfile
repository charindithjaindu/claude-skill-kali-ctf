FROM kalilinux/kali-rolling:latest

ENV DEBIAN_FRONTEND=noninteractive

# Layer 1: Essentials & base utils
RUN apt-get update && apt-get install -y --fix-missing \
    curl wget git vim nano \
    python3 python3-pip python3-venv \
    less tree tmux pv socat \
    file xxd hexedit \
    default-jre \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Layer 2: Network tools
RUN apt-get update && apt-get install -y --fix-missing \
    nmap \
    netcat-traditional netcat-openbsd \
    tcpdump \
    net-tools iputils-ping dnsutils traceroute \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Layer 3: Web exploitation tools
RUN apt-get update && apt-get install -y --fix-missing \
    gobuster ffuf sqlmap \
    nikto \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Layer 4: Password cracking
RUN apt-get update && apt-get install -y --fix-missing \
    john hashcat hydra \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Layer 5: Forensics & Steganography
RUN apt-get update && apt-get install -y --fix-missing \
    openssl binwalk \
    foremost steghide exiftool \
    wireshark-common \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Layer 6: Reverse Engineering & Binary Exploitation
RUN apt-get update && apt-get install -y --fix-missing \
    gdb ltrace strace \
    radare2 \
    patchelf checksec \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Layer 7: Wordlists
RUN apt-get update && apt-get install -y --fix-missing wordlists \
    && apt-get clean && rm -rf /var/lib/apt/lists/* || true

# Install Python CTF libraries
RUN pip3 install --break-system-packages \
    pwntools \
    requests \
    beautifulsoup4 \
    cryptography \
    paramiko \
    scapy \
    z3-solver \
    pycryptodome

# Create working directory for CTF challenges
WORKDIR /ctf

# Helpful aliases
RUN echo 'alias ll="ls -la"' >> /root/.bashrc && \
    echo 'alias ..="cd .."' >> /root/.bashrc && \
    echo 'export PS1="\[\033[01;31m\][kali-ctf]\[\033[00m\] \w \$ "' >> /root/.bashrc

# Keep container running
CMD ["/bin/bash"]
