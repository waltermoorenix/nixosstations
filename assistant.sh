#!/usr/bin/env bash
shopt -s extglob

GREEN='\033[0;32m'
NC='\033[0m'

printf "${GREEN}"
cat << "EOF"
    .--.
   |o_o |
   |:_/ |
  //   \ \
 (|     | )
/'\_   _/`\
\___)=(___/ W4|t3r M00r3
------------------------------------------------
NixOS Assistant v1.3
EOF
printf "Hello, ${GREEN}Vito${NC}! Welcome aboard.\n\n"
printf "${NC}"

while true; do
    printf "${GREEN}═══ Options ═══${NC}\n"
    printf "1) Clean ~/Downloads\n"
    printf "2) Edit configuration.nix\n"
    printf "3) Rebuild NixOS\n"
    printf "4) Clean old generations\n"
    printf "5) Quit\n"
    printf "${GREEN}═══════════════════════${NC}\n"
    printf "Choose (1-5): ${NC}"
    read choice

    case $choice in
        # ... rest unchanged
    esac
done
