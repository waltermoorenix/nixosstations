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
    read -r choice

    case $choice in
        1)
            echo -e "${GREEN}Cleaning ~/Downloads...${NC}"
            # safer: delete contents, not the directory itself
            if [ -d "$HOME/Downloads" ]; then
                find "$HOME/Downloads" -mindepth 1 -maxdepth 1 -exec rm -rf {} +
                echo -e "${GREEN}~/Downloads cleaned.${NC}"
            else
                echo -e "${NC}No ~/Downloads directory found.${NC}"
            fi
            echo
            ;;
        2)
            echo -e "${GREEN}Opening /etc/nixos/configuration.nix...${NC}"
            # change $EDITOR if you prefer micro/emacs/etc.
            sudo "${EDITOR:-nano}" /etc/nixos/configuration.nix
            echo
            ;;
        3)
            echo -e "${GREEN}Rebuilding NixOS (nixos-rebuild switch)...${NC}"
            sudo nixos-rebuild switch
            rc=$?
            if [ $rc -eq 0 ]; then
                echo -e "${GREEN}Rebuild completed successfully.${NC}"
            else
                echo -e "${NC}Rebuild failed with exit code $rc.${NC}"
            fi
            echo
            ;;
        4)
            echo -e "${GREEN}Cleaning old generations (nix-collect-garbage -d)...${NC}"
            sudo nix-collect-garbage -d
            echo -e "${GREEN}Garbage collection complete.${NC}"
            echo
            ;;
        5)
            echo -e "${GREEN}Goodbye, Vito!${NC}"
            break
            ;;
        *)
            echo -e "${NC}Invalid choice. Please select 1-5.${NC}"
            echo
            ;;
    esac
done
